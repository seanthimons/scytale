#' Download one CIPHER DuckDB database
#'
#' The transfer goes directly to a temporary directory under the destination.
#' File size and available Figshare MD5 and enclosed SHA-256 checksums are
#' verified before publishing the database. ZIP files are discarded after
#' extraction. Allow space for both the archive and its extracted database.
#'
#' Later calls refresh metadata and check the local database before reuse.
#' Open files read-only to preserve their checksums. If an existing directory
#' fails verification, move it aside or choose a new destination.
#'
#' @param dataset One exact dataset key from \code{\link{cipher_databases}}.
#' @param dest_dir Destination directory, created if needed. Each download
#'   gets a subdirectory identified by article, version and file ID.
#' @inheritParams cipher_databases
#' @return Absolute path to the local .duckdb file.
#' @examples
#' \dontrun{
#' path <- cipher_download("platform/ciexpo_emission", tempdir(), version = 1)
#' file.info(path)$size
#' }
#' @export
cipher_download <- function(dataset, dest_dir, version = NULL) {
  check_string(dataset, 'dataset')
  check_string(dest_dir, 'dest_dir')
  if (dataset %in% c('platform', 'source')) {
    stop('Choose one dataset key from cipher_databases().')
  }
  item <- cipher_databases(dataset, version)
  if (!dir.exists(dest_dir) && !dir.create(dest_dir, recursive = TRUE)) {
    stop('Cannot create destination directory: ', dest_dir)
  }
  dest_dir <- normalizePath(dest_dir, mustWork = TRUE)
  release <- sprintf(
    'cipher-%.0f-v%.0f-%.0f',
    item$article_id,
    item$version,
    item$file_id
  )
  target <- file.path(dest_dir, release)
  db <- sub('[.]zip$', '', item$filename)
  path <- file.path(target, db)
  if (file.exists(target)) {
    receipt <- file.path(target, 'checksums.txt')
    if (
      file.exists(path) &&
        file.exists(receipt) &&
        identical(readLines(receipt, n = 3L), database_checksums(path, item))
    ) {
      return(path)
    }
    stop(
      'Cannot verify existing download. Move aside this directory or use another destination: ',
      target
    )
  }

  stage <- tempfile('.cipher-', tmpdir = dest_dir)
  if (!dir.create(stage, mode = '0700')) {
    stop('Cannot create staging directory.')
  }
  on.exit(unlink(stage, recursive = TRUE), add = TRUE)
  transfer <- file.path(stage, item$filename)
  fetch_file(item$download_url, transfer)
  if (!isTRUE(file.size(transfer) == item$bytes)) {
    stop('Download size mismatch for ', item$filename)
  }
  if (
    !is.na(item$md5) &&
      digest::digest(file = transfer, algo = 'md5') != item$md5
  ) {
    stop('MD5 mismatch for ', item$filename)
  }
  expected <- NULL
  if (endsWith(transfer, '.zip')) {
    expected <- extract_database(transfer, stage, db)
    unlink(transfer)
  }
  local_db <- file.path(stage, db)
  header <- readBin(local_db, 'raw', n = 12L)
  if (!identical(header[9:12], charToRaw('DUCK'))) {
    stop('Missing DuckDB signature in ', db)
  }
  sums <- database_checksums(local_db, item)
  if (!is.null(expected) && sums[2L] != expected) {
    stop('SHA-256 mismatch for ', db)
  }
  writeLines(sums, file.path(stage, 'checksums.txt'))
  if (file.exists(target) || !file.rename(stage, target)) {
    stop('Cannot publish verified database in ', target)
  }
  path
}

# Bind the local digest to the remote object even when Figshare omits MD5.
database_checksums <- function(path, item) {
  c(
    sprintf('%.0f %s', item$bytes, item$md5),
    digest::digest(file = path, algo = 'sha256')
  )
}

fetch_file <- function(url, path) {
  httr2::request(url) |>
    httr2::req_options(
      connecttimeout = 30,
      low_speed_limit = 1,
      low_speed_time = 120
    ) |>
    httr2::req_perform(path = path)
}

extract_database <- function(archive, stage, db) {
  entries <- zip::zip_list(archive)
  sidecar <- paste0(db, '.sha256')
  # Only regular, flat files bearing the exact expected names can be written.
  if (
    !db %in% entries$filename ||
      anyDuplicated(entries$filename) ||
      !all(entries$type == 'file') ||
      !all(entries$filename %in% c(db, sidecar)) ||
      any(entries$uncompressed_size[entries$filename == sidecar] > 4096)
  ) {
    stop('Unexpected or unsafe ZIP contents for ', db)
  }
  zip::unzip(
    archive,
    files = entries$filename,
    exdir = stage,
    overwrite = FALSE,
    junkpaths = TRUE
  )
  if (!sidecar %in% entries$filename) {
    return(NULL)
  }
  line <- readLines(file.path(stage, sidecar), warn = FALSE)
  if (
    length(line) != 1L ||
      !grepl('^[[:xdigit:]]{64} +', line) ||
      sub('^[[:xdigit:]]{64} +[*]?', '', line) != db
  ) {
    stop('Invalid SHA-256 checksum file for ', db)
  }
  tolower(substr(line, 1, 64))
}
