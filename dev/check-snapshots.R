# Run from the repository root. Only the workflow's gh steps need credentials.
source("R/figshare.R")
source("R/updates.R")

snapshot_issue <- function(updates, reported) {
  # Article versions can change without any database changing. Keep one
  # marker per dataset so a partial revision doesn't repeat the whole release.
  updates$marker <- sprintf("<!-- scytale:%s:%s -->", updates$dataset, updates$latest)
  fresh <- updates[updates$update_available & !updates$marker %in% reported, ]
  if (!nrow(fresh)) return(NULL)

  version <- unique(fresh$version)
  stopifnot(length(version) == 1L)
  article <- sprintf("https://api.figshare.com/v2/articles/%.0f/versions/%.0f",
                     cipher_articles[["platform"]], version)
  rows <- sprintf("| `%s` | `%s` | %.1f |", fresh$dataset, fresh$latest,
                  fresh$bytes / 1024^2)
  list(
    title = sprintf("New CIPHER snapshots in Figshare v%.0f (%s)", version,
                    paste(unique(fresh$latest), collapse = ", ")),
    body = paste(c(
      sprintf("[Figshare v%.0f](%s) includes the following snapshots.", version, article),
      "",
      "| Dataset | Snapshot | ZIP (MiB) |",
      "| --- | --- | ---: |",
      rows,
      "",
      "Review these snapshots and update any pinned versions as needed.",
      "To download the first listed database in R, run",
      "",
      "```r",
      sprintf('scytale::cipher_download("%s", "~/cipher-data", version = %.0f)',
              fresh$dataset[1L], version),
      "```",
      "",
      fresh$marker
    ), collapse = "\n")
  )
}

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE)
  stopifnot(length(args) == 2L)
  # Version 1 (2026 Q4 r1) predates monitoring. Issues remember later releases.
  updates <- cipher_check_updates(version = 1)
  print(updates[c("dataset", "latest", "version")], row.names = FALSE)
  issue <- snapshot_issue(updates, readLines(args[1L], warn = FALSE))
  if (is.null(issue)) {
    writeLines(character(), args[2L])
    message("No unreported CIPHER snapshots.")
  } else {
    jsonlite::write_json(issue, args[2L], auto_unbox = TRUE)
  }
}
