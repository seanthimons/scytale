#' Query a remote or local CIPHER database
#'
#' Supply either a remote source dataset key or a path to a local DuckDB
#' file. Both modes attach the database read-only as \code{src} and make it
#' the current database. Use \code{\link{cipher_tbl}} to query tables with
#' dplyr, or pass SQL to \code{DBI::dbGetQuery()}.
#'
#' Install the optional DBI and duckdb packages first. DuckDB normally
#' loads its httpfs extension automatically for HTTPS access. The first
#' use may need to install the extension. Remote reads transfer blocks
#' on demand and large scans can transfer most of the database. Partial
#' reads do not verify the whole-file checksum.
#'
#' Quarterly platform files are ZIP archives. Use \code{\link{cipher_download}}
#' to extract one before connecting. A local path requires no metadata
#' request or network access.
#'
#' @param dataset One standalone key such as \code{"source/ciexpo_media"}
#'   from \code{\link{cipher_databases}}. Omit when using \code{path}.
#' @param version Optional positive integer Figshare article version for
#'   remote access. The default selects the latest version. Use
#'   \code{\link{cipher_versions}} to see which versions are available.
#' @param path Path to an existing local DuckDB file, for example the value
#'   returned by \code{\link{cipher_download}}.
#' @return A DuckDB DBI connection usable with DBI and dbplyr. Close it with
#'   \code{DBI::dbDisconnect(con)} when finished.
#' @examples
#' \dontrun{
#' library(dplyr)
#' con <- cipher_connect("source/ciexpo_media", version = 2)
#' tryCatch(
#'   cipher_tbl(con, "ciexpo_media", "chemicals") %>%
#'     select(preferred_name) %>%
#'     head(5) %>%
#'     collect(),
#'   finally = DBI::dbDisconnect(con)
#' )
#'
#' file <- cipher_download("platform/ciexpo_emission", tempdir(), version = 1)
#' con <- cipher_connect(path = file)
#' tryCatch(
#'   cipher_tbl(con, "main", "_release") %>%
#'     select(release_version, revision) %>%
#'     collect(),
#'   finally = DBI::dbDisconnect(con)
#' )
#' }
#' @export
cipher_connect <- function(dataset = NULL, version = NULL, path = NULL) {
  if (is.null(dataset) == is.null(path)) {
    stop('Supply exactly one of dataset or path.')
  }
  if (!is.null(path)) {
    check_string(path, 'path')
    if (!is.null(version)) {
      stop('version is only used with a remote dataset.')
    }
    if (!file.exists(path) || dir.exists(path)) {
      stop('Local DuckDB file does not exist: ', path)
    }
    if (endsWith(tolower(path), '.zip')) {
      stop('Extract the ZIP before connecting to a local DuckDB file.')
    }
    path <- normalizePath(path, winslash = '/', mustWork = TRUE)
  } else {
    check_string(dataset, 'dataset')
    if (!startsWith(dataset, 'source/')) {
      stop(
        'Choose a source/ key for remote access. For a platform ZIP, ',
        'use cipher_download() and pass the returned path to cipher_connect(path = ...).'
      )
    }
  }

  if (
    !requireNamespace('DBI', quietly = TRUE) ||
      !requireNamespace('duckdb', quietly = TRUE)
  ) {
    stop('Install the DBI and duckdb packages to use cipher_connect().')
  }
  if (is.null(path)) {
    path <- cipher_databases(dataset, version)$download_url
  }

  con <- DBI::dbConnect(duckdb::duckdb())
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  DBI::dbExecute(
    con,
    paste('ATTACH', DBI::dbQuoteString(con, path), 'AS src (READ_ONLY)')
  )
  DBI::dbExecute(con, 'USE src')
  on.exit(NULL)
  con
}

#' Query a CIPHER table with dplyr
#'
#' Install dplyr and dbplyr to use this helper. Apply dplyr verbs to build
#' a query that runs in DuckDB. Use \code{dplyr::collect()} to bring the
#' result into R before closing the connection.
#'
#' @param con An open DuckDB connection from \code{\link{cipher_connect}}.
#' @param schema Schema name, such as \code{"ciexpo_media"} or \code{"main"}.
#' @param table Table or view name within the schema, such as \code{"chemicals"}.
#' @return A lazy dbplyr table. The caller retains the connection.
#' @examples
#' \dontrun{
#' library(dplyr)
#' con <- cipher_connect("source/ciexpo_media", version = 2)
#' tryCatch(
#'   cipher_tbl(con, "ciexpo_media", "chemicals") %>%
#'     filter(cichem_id == "CICHEM000201822") %>%
#'     distinct(cichem_id, preferred_name, dtxsid) %>%
#'     collect(),
#'   finally = DBI::dbDisconnect(con)
#' )
#' }
#' @export
cipher_tbl <- function(con, schema, table) {
  check_string(schema, 'schema')
  check_string(table, 'table')
  if (!inherits(con, 'duckdb_connection') || !DBI::dbIsValid(con)) {
    stop('con must be an open DuckDB connection.')
  }
  if (
    !requireNamespace('dplyr', quietly = TRUE) ||
      !requireNamespace('dbplyr', quietly = TRUE)
  ) {
    stop('Install the dplyr and dbplyr packages to use cipher_tbl().')
  }
  dplyr::tbl(con, dbplyr::in_schema(schema, table))
}
