# Exercise the workflow offline from the repository root.
source("dev/check-snapshots.R")

original <- jsonlite::read_json("tests/testthat/fixtures/articles.json")[["35297437"]]
current <- original
current$version <- 2L
check <- function(reported = character()) {
  httr2::local_mocked_responses(function(req) {
    url <- "https://api.figshare.com/v2/articles/35297437"
    stopifnot(req$url %in% c(url, paste0(url, "/versions/1")))
    article <- if (req$url == url) current else original
    httr2::response(
      headers = list("content-type" = "application/json"),
      body = charToRaw(jsonlite::toJSON(article, auto_unbox = TRUE, digits = NA))
    )
  })
  snapshot_issue(cipher_check_updates(version = 1), reported)
}

# A metadata-only edit should remain silent.
stopifnot(is.null(check()))
current$files <- lapply(current$files, function(file) {
  file$name <- sub("2026q4_r1", "2027q1_r1", file$name)
  file
})
issue <- check()
reported <- strsplit(issue$body, "\n", fixed = TRUE)[[1L]]
stopifnot(
  grepl("2027q1_r1", issue$title),
  sum(startsWith(reported, "<!-- scytale:")) == 10L,
  is.null(check(reported))
)

# A later correction should report only the affected database.
current$version <- 3L
current$files[[2]]$name <- sub("_r1", "_r2", current$files[[2]]$name)
revision <- check(reported)
stopifnot(
  grepl("platform/ciexpo_emission", revision$body),
  grepl("2027q1_r2", revision$body),
  !grepl("platform/cichem_views", revision$body),
  is.null(check(c(reported, strsplit(revision$body, "\n", fixed = TRUE)[[1L]])))
)
