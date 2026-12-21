# Generated with specmill; do not edit by hand.
testthat::test_that("get_chemical_collections_by_name completes the fixed request contract", {
  captured <- NULL
  calls <- 0L
  mock <- function(...) { calls <<- calls + 1L; captured <<- list(...); base::evalq(list(ok = TRUE), envir = base::baseenv()) }
  testthat::local_mocked_bindings(api_request = mock, .package = "scytale")
  result <- scytale::get_chemical_collections_by_name("name" = "CIEXPO-Use: elasticizer", "projection" = "full")
  testthat::expect_identical(captured, base::evalq(list(method = "GET", path = "/chemical/collections/search/by-name/{name}", path_params = list(name = "CIEXPO-Use: elasticizer"), query = list(projection = "full"), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org")), envir = base::baseenv()))
  testthat::expect_identical(calls, 1L)
  testthat::expect_identical(result, base::evalq(list(ok = TRUE), envir = base::baseenv()))
})
