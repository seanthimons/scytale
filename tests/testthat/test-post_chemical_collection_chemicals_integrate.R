# Generated with specmill; do not edit by hand.
testthat::test_that("post_chemical_collection_chemicals_integrate completes the fixed request contract", {
  captured <- NULL
  calls <- 0L
  mock <- function(...) { calls <<- calls + 1L; captured <<- list(...); base::evalq(list(ok = TRUE), envir = base::baseenv()) }
  testthat::local_mocked_bindings(api_request = mock, .package = "scytale")
  result <- scytale::post_chemical_collection_chemicals_integrate("body" = base::evalq(list(collections = list(list(856L))), envir = base::baseenv()))
  testthat::expect_identical(captured, base::evalq(list(method = "POST", path = "/chemical/collection/chemicals/integrate", path_params = list(), query = list(), body = list(collections = list(list(856L))), request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org")), envir = base::baseenv()))
  testthat::expect_identical(calls, 1L)
  testthat::expect_identical(result, base::evalq(list(ok = TRUE), envir = base::baseenv()))
})
