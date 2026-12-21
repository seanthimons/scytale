#' Look up chemical identities in an offline CICHEM snapshot
#'
#' Search the extracted platform/cichem_views database by exact value,
#' ignoring case and surrounding whitespace. Supply a path or an open
#' connection. No files are downloaded and no API calls are made.
#'
#' @param query A character vector of one or more names or identifiers.
#'   Keep CAS RN hyphens and the prefixes on DTXSIDs and CICHEM IDs.
#' @param con An open DuckDB connection to CICHEM, such as one returned by
#'   \code{\link{cipher_connect}}. The caller retains this connection.
#' @param path An extracted CICHEM DuckDB file. If supplied, the connection
#'   is opened read-only and closed before returning.
#' @param type One of "auto" (search all fields), "name" (primary and
#'   systematic names), "synonym", "casrn", "dtxsid", "inchikey" or
#'   "cichem_id". Applies to the entire query vector.
#' @param include_inactive Also match retired CAS RNs and DTXSIDs. These
#'   matches are labelled inactive in the matched_by column. Only active
#'   identifiers appear in the returned lists.
#' @return A data frame with one row per input position and matching chemical,
#'   ordered by query_index and cichem_id. Unmatched inputs have no rows.
#'   The query and matched_by columns record the input and matching fields.
#'   Each row includes the CICHEM ID, preferred and systematic names, CICOMP ID,
#'   InChIKey and list columns cas_rns, dtxsids and synonyms. Review all matches
#'   before choosing a chemical.
#' @examples
#' \dontrun{
#' # Use a previously extracted platform/cichem_views file.
#' hits <- cipher_lookup(c("Bisphenol A", "BPA", "80-05-7"),
#'                       path = "path/to/cichem.duckdb")
#' hits[c("query", "matched_by", "cichem_id", "preferred_name")]
#' }
#' @seealso \code{\link{cipher_download}}, \code{\link{cipher_connect}}
#' @export
cipher_lookup <- function(
  query,
  con = NULL,
  path = NULL,
  type = 'auto',
  include_inactive = FALSE
) {
  if (
    !is.character(query) ||
      !is.null(dim(query)) ||
      !length(query) ||
      anyNA(query) ||
      !all(nzchar(trimws(query)))
  ) {
    stop('query must contain one or more nonempty character strings.')
  }
  types <- c(
    'auto',
    'name',
    'synonym',
    'casrn',
    'dtxsid',
    'inchikey',
    'cichem_id'
  )
  check_string(type, 'type')
  if (!type %in% types) {
    stop('type must be one of ', paste(types, collapse = ', '))
  }
  if (
    !is.logical(include_inactive) ||
      length(include_inactive) != 1L ||
      is.na(include_inactive)
  ) {
    stop('include_inactive must be TRUE or FALSE.')
  }
  if (is.null(con) == is.null(path)) {
    stop(
      'Supply exactly one of con or path for the platform/cichem_views database.'
    )
  }
  if (is.null(con)) {
    con <- cipher_connect(path = path)
    on.exit(DBI::dbDisconnect(con))
  } else if (!inherits(con, 'duckdb_connection') || !DBI::dbIsValid(con)) {
    stop('con must be an open DuckDB connection.')
  }
  tables <- DBI::dbGetQuery(
    con,
    "
    SELECT table_name FROM information_schema.tables
    WHERE table_catalog = current_database() AND table_schema = 'cichem_views'
  "
  )
  if (
    !all(
      c('mv_chemical_compounds', 'mv_chemical_identifiers') %in%
        tables$table_name
    )
  ) {
    stop('The current database must be the platform/cichem_views snapshot.')
  }

  # The two tables share chemical_id. The compounds table's id is a
  # separate surrogate key in the 2026 Q4 snapshot.
  result <- DBI::dbGetQuery(
    con,
    lookup_sql,
    params = list(list(unname(trimws(query))), type, include_inactive)
  )
  result$query <- unname(query[result$query_index])
  result
}

# Match the entire input vector in one query. Aggregate identifiers only
# for matched chemicals, once per chemical even when inputs repeat.
lookup_sql <- "
WITH inputs AS (
  SELECT ordinality AS query_index, lower(term) AS term, $2 AS kind
  FROM unnest($1::VARCHAR[]) WITH ORDINALITY AS t(term, ordinality)
),
hits AS (
  SELECT query_index, chemical_id, 'preferred_name' AS field
  FROM inputs JOIN cichem_views.mv_chemical_compounds ON term = lower(trim(primary_name))
  WHERE kind IN ('auto', 'name')
  UNION ALL
  SELECT query_index, chemical_id, 'systematic_name'
  FROM inputs JOIN cichem_views.mv_chemical_compounds ON term = lower(trim(systematic_name))
  WHERE kind IN ('auto', 'name')
  UNION ALL
  SELECT query_index, chemical_id, 'inchikey'
  FROM inputs JOIN cichem_views.mv_chemical_compounds ON term = lower(inchikey)
  WHERE kind IN ('auto', 'inchikey')
  UNION ALL
  SELECT query_index, chemical_id, 'cichem_id'
  FROM inputs JOIN cichem_views.mv_chemical_compounds ON term = lower(cichem_id)
  WHERE kind IN ('auto', 'cichem_id')
  UNION ALL
  SELECT query_index, chemical_id,
         CASE WHEN active THEN '' ELSE 'inactive_' END ||
         CASE WHEN type_name = 'cas_rn' THEN 'casrn' ELSE type_name END
  FROM inputs JOIN cichem_views.mv_chemical_identifiers ON term = lower(trim(value))
  WHERE type_name IN ('cas_rn', 'dtxsid', 'synonym')
    AND (active OR ($3 AND type_name IN ('cas_rn', 'dtxsid')))
    AND (kind = 'auto' OR kind = CASE WHEN type_name = 'cas_rn' THEN 'casrn' ELSE type_name END)
),
matches AS (
  SELECT query_index, chemical_id, string_agg(DISTINCT field, ', ' ORDER BY field) AS matched_by
  FROM hits GROUP BY query_index, chemical_id
),
identifiers AS (
  SELECT chemical_id,
         list(DISTINCT value ORDER BY value) FILTER (WHERE type_name = 'cas_rn') AS cas_rns,
         list(DISTINCT value ORDER BY value) FILTER (WHERE type_name = 'dtxsid') AS dtxsids,
         list(DISTINCT value ORDER BY value) FILTER (WHERE type_name = 'synonym') AS synonyms
  FROM cichem_views.mv_chemical_identifiers
  WHERE active AND value IS NOT NULL AND chemical_id IN (SELECT chemical_id FROM matches)
  GROUP BY chemical_id
)
SELECT m.query_index, m.matched_by, c.cichem_id, c.primary_name AS preferred_name,
       c.systematic_name, c.cicomp_id, c.inchikey,
       coalesce(i.cas_rns, []) AS cas_rns, coalesce(i.dtxsids, []) AS dtxsids,
       coalesce(i.synonyms, []) AS synonyms
FROM matches m
JOIN cichem_views.mv_chemical_compounds c USING (chemical_id)
LEFT JOIN identifiers i USING (chemical_id)
ORDER BY m.query_index, c.cichem_id
"
