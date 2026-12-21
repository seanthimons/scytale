# Figshare article IDs, independent of the file IDs assigned to each release.
cipher_articles <- c(
  platform = 35297437,
  'source/ciexpo_media' = 34439610,
  'source/ciexpo_use' = 34436973,
  'source/ciexpo_emission' = 34448379,
  'source/ciexpo_intake' = 34449465,
  'source/citox_profiling' = 34500729,
  'source/citk' = 35054437
)

#' Discover CIPHER databases on Figshare
#'
#' Queries public metadata for the quarterly platform snapshots and six
#' standalone source articles. This does not download any database files.
#'
#' @param dataset NULL for all articles, "platform" for quarterly archives,
#'   "source" for standalone databases, or one exact dataset key from the
#'   result. An exact key queries only the relevant article.
#' @param version A positive integer Figshare article version, or NULL for
#'   the latest. Select one article before pinning a version. The version
#'   in a database filename can differ from the article version.
#' @return A data frame with dataset keys, download sizes in bytes (compressed
#'   for ZIPs), article IDs and versions, file IDs, names, MD5 checksums
#'   (NA if unavailable), download URLs and versioned article URLs.
#' @seealso \code{\link{cipher_check_updates}}, \code{\link{cipher_download}}
#' @examples
#' \dontrun{
#' cipher_databases()
#' cipher_databases("platform", version = 1)
#' cipher_databases("source/ciexpo_media", version = 2)
#' }
#' @export
cipher_databases <- function(dataset = NULL, version = NULL) {
  articles <- cipher_articles
  if (!is.null(dataset)) {
    check_string(dataset, 'dataset')
    if (dataset == 'source') {
      articles <- articles[names(articles) != 'platform']
    } else if (startsWith(dataset, 'platform/')) {
      articles <- articles['platform']
    } else if (dataset %in% names(articles)) {
      articles <- articles[dataset]
    } else {
      stop('Unknown dataset. Use cipher_databases() to list dataset keys.')
    }
  }
  if (
    !is.null(version) && (length(articles) != 1L || !positive_integer(version))
  ) {
    stop('Pin a positive integer version for a single article.')
  }

  rows <- lapply(names(articles), function(key) {
    id <- articles[[key]]
    url <- sprintf('https://api.figshare.com/v2/articles/%.0f', id)
    if (!is.null(version)) {
      url <- sprintf('%s/versions/%.0f', url, version)
    }
    article <- httr2::request(url) |>
      httr2::req_timeout(30) |>
      httr2::req_perform() |>
      httr2::resp_body_json(simplifyVector = FALSE)
    if (
      !isTRUE(article$id == id) ||
        !positive_integer(article$version) ||
        (!is.null(version) && article$version != version)
    ) {
      stop('Unexpected article or version returned by Figshare for ', key)
    }
    article_files(article, key, url)
  })
  catalog <- do.call(rbind, rows)
  if (!is.null(dataset) && !dataset %in% c('source', 'platform')) {
    catalog <- catalog[catalog$dataset == dataset, , drop = FALSE]
  }
  if (!nrow(catalog) || anyDuplicated(catalog$dataset)) {
    stop(
      'Missing or ambiguous dataset in this release. Check cipher_databases().'
    )
  }
  rownames(catalog) <- NULL
  catalog
}

check_string <- function(x, label) {
  if (!is.character(x) || length(x) != 1L || is.na(x) || !nzchar(trimws(x))) {
    stop(label, ' must be one nonempty string.')
  }
}

positive_integer <- function(x) {
  is.numeric(x) && length(x) == 1L && is.finite(x) && x > 0 && x == floor(x)
}

# Quarterly archives and extracted databases share the same release label.
platform_db_pattern <- '^ciri-dp_([a-z0-9_]+)_([0-9]{4}q[1-4])_r([0-9]+)[.]duckdb$'

article_files <- function(article, key, url) {
  platform <- key == 'platform'
  suffix <- if (platform) '.duckdb.zip' else '.duckdb'
  files <- Filter(function(f) endsWith(f$name, suffix), article$files)
  if (!length(files)) {
    stop('No ', suffix, ' files in article ', article$id)
  }
  rows <- lapply(files, function(f) {
    if (
      !positive_integer(f$id) ||
        !positive_integer(f$size) ||
        !grepl('^[a-zA-Z0-9_-]+[.]duckdb([.]zip)?$', f$name) ||
        !identical(
          f$download_url,
          sprintf('https://ndownloader.figshare.com/files/%.0f', f$id)
        )
    ) {
      stop('Invalid file metadata for article ', article$id)
    }
    if (platform) {
      db <- sub('[.]zip$', '', f$name)
      if (!grepl(platform_db_pattern, db)) {
        stop('Unrecognized platform archive: ', f$name)
      }
      key <- paste0('platform/', sub(platform_db_pattern, '\\1', db))
    }
    md5 <- f$computed_md5
    if (is.null(md5) || identical(md5, '')) {
      md5 <- f$supplied_md5
    }
    if (is.null(md5) || identical(md5, '')) {
      md5 <- NA_character_
    }
    if (!is.na(md5) && !grepl('^[[:xdigit:]]{32}$', md5)) {
      stop('Invalid MD5 metadata for ', f$name)
    }
    data.frame(
      dataset = key,
      bytes = as.double(f$size),
      article_id = article$id,
      version = article$version,
      file_id = f$id,
      filename = f$name,
      md5 = tolower(md5),
      download_url = f$download_url,
      article_url = sub('/versions/[0-9]+$', '', url) |>
        paste0('/versions/', article$version)
    )
  })
  do.call(rbind, rows)
}
