#' Check for new quarterly CIPHER snapshots
#'
#' Compare the latest files in Figshare article 35297437 with the newest
#' snapshot of each dataset in a download folder, or with a pinned article
#' version. Only public metadata is requested. No databases are downloaded,
#' opened or hashed.
#'
#' @param dataset "platform" for all quarterly datasets or an exact key
#'   such as "platform/cichem_views". Standalone source files are excluded.
#' @param dest_dir An existing directory, by default the working directory.
#'   Looks for extracted databases with their original names here and in
#'   the release directories created by \code{\link{cipher_download}}.
#' @param version A positive integer Figshare article version to compare
#'   against instead of local files. Omit \code{dest_dir} when using this.
#' @return A data frame with one row per latest dataset. The \code{baseline}
#'   and \code{latest} columns show the quarter and revision from the filenames.
#'   \code{update_available} is true for \code{new_quarter}, \code{new_revision}
#'   or a \code{new_dataset} absent from a pinned version. Other statuses are
#'   \code{current}, \code{ahead} and \code{not_downloaded}. The \code{version}
#'   and compressed \code{bytes} refer to the latest Figshare article.
#' @details A change to article metadata alone does not count as a new
#'   snapshot. This checks release labels only. Use \code{\link{cipher_download}}
#'   to verify a file before reuse.
#' @examples
#' \dontrun{
#' updates <- cipher_check_updates(dest_dir = "~/cipher-data")
#' updates[updates$update_available, ]
#' cipher_check_updates("platform/cichem_views", version = 1)
#' }
#' @export
cipher_check_updates <- function(dataset = 'platform', dest_dir = '.', version = NULL) {
  check_string(dataset, 'dataset')
  if (dataset != 'platform' && !startsWith(dataset, 'platform/')) {
    stop('Choose "platform" or a quarterly platform/ dataset.')
  }
  if (is.null(version)) {
    check_string(dest_dir, 'dest_dir')
    if (!dir.exists(dest_dir)) {
      stop('Download directory does not exist: ', dest_dir)
    }
    baseline <- local_snapshots(dest_dir)
  } else {
    if (!missing(dest_dir)) {
      stop('Supply either dest_dir or version.')
    }
    if (!positive_integer(version)) {
      stop('Use a positive integer article version.')
    }
  }

  catalog <- cipher_databases(dataset)
  latest <- platform_snapshots(catalog$filename)
  if (!is.null(version)) {
    if (version > catalog$version[1L]) {
      stop('Requested version exceeds the latest Figshare article version.')
    }
    baseline <- if (version == catalog$version[1L]) {
      latest
    } else {
      platform_snapshots(cipher_databases('platform', version)$filename)
    }
  }

  # match() takes the first (most recent) copy of each dataset.
  baseline <- baseline[match(latest$dataset, baseline$dataset), , drop = FALSE]
  status <- rep('ahead', nrow(latest))
  missing_status <- if (is.null(version)) 'not_downloaded' else 'new_dataset'
  status[is.na(baseline$quarter)] <- missing_status
  status[latest$quarter > baseline$quarter] <- 'new_quarter'
  same <- latest$quarter == baseline$quarter
  status[same & latest$revision > baseline$revision] <- 'new_revision'
  status[same & latest$revision == baseline$revision] <- 'current'

  data.frame(
    dataset = catalog$dataset,
    baseline = baseline$label,
    latest = latest$label,
    status = status,
    update_available = status %in% c('new_quarter', 'new_revision', 'new_dataset'),
    version = catalog$version,
    bytes = catalog$bytes
  )
}

platform_snapshots <- function(files) {
  db <- sub('[.]zip$', '', files)
  data.frame(
    dataset = sub(platform_db_pattern, 'platform/\\1', db),
    quarter = sub(platform_db_pattern, '\\2', db),
    revision = as.numeric(sub(platform_db_pattern, '\\3', db)),
    label = sub(platform_db_pattern, '\\2_r\\3', db)
  )
}

local_snapshots <- function(dest_dir) {
  pattern <- sprintf('^cipher-%.0f-v[0-9]+-[0-9]+$', cipher_articles[['platform']])
  releases <- list.files(dest_dir, pattern = pattern, full.names = TRUE)
  paths <- list.files(
    c(dest_dir, releases[dir.exists(releases)]),
    pattern = platform_db_pattern,
    full.names = TRUE
  )
  snapshots <- platform_snapshots(basename(paths[!dir.exists(paths)]))
  newest <- order(snapshots$quarter, snapshots$revision, decreasing = TRUE)
  snapshots[newest, , drop = FALSE]
}
