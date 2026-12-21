# Generated with specmill; do not edit by hand.
testthat::test_that("get_hazard_targeted_assays_bioactivity_summary_assay_list_by_cichem_id completes the fixed request contract", {
  captured <- NULL
  calls <- 0L
  mock <- function(...) { calls <<- calls + 1L; captured <<- list(...); base::evalq(list(ok = TRUE), envir = base::baseenv()) }
  testthat::local_mocked_bindings(api_request = mock, .package = "scytale")
  result <- scytale::get_hazard_targeted_assays_bioactivity_summary_assay_list_by_cichem_id("cichem_id" = "CICHEM000201822", "projection" = "cipher-lst-cov-histo")
  testthat::expect_identical(captured, base::evalq(list(method = "GET", path = "/hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}", path_params = list(cichemId = "CICHEM000201822"), query = list(projection = "cipher-lst-cov-histo"), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org")), envir = base::baseenv()))
  testthat::expect_identical(calls, 1L)
  testthat::expect_identical(result, base::evalq(list(ok = TRUE), envir = base::baseenv()))
})
