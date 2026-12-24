# Generated with specmill; do not edit by hand.
cipher_health_probe <- function() {
  params <- base::list()
  result <- api_request(method = "GET", path = "/actuator/health", path_params = base::list(), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

# Generated with specmill; do not edit by hand.
figshare_versions_probe <- function() {
  params <- base::list()
  result <- api_request(method = "GET", path = "/v2/articles/35297437/versions", path_params = base::list(), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.figshare.com"))
  result
}
