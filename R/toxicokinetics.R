#' Retrieve chemical inputs for in vitro to in vivo extrapolation
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-ivive-chemicals.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Toxicokinetics endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_ivive_chemicals_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-ivive-chemicals")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_ivive_chemicals_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-ivive-chemicals"), description = "Response view. Choose one of cipher-ivive-chemicals.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/ivive/chemicals/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve high-throughput toxicokinetics data
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of standard.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Toxicokinetics endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_ivive_httk_by_cichem_id(cichem_id = "CICHEM000201822", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_ivive_httk_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("standard"), description = "Response view. Choose one of standard.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/ivive/httk/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve in vitro toxicokinetics data
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of standard.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Toxicokinetics endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_ivive_invitrotk_by_cichem_id(cichem_id = "CICHEM000201822", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_ivive_invitrotk_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("standard"), description = "Response view. Choose one of standard.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/ivive/invitrotk/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve in vivo toxicokinetics data
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of standard.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Toxicokinetics endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_ivive_invivo_by_cichem_id(cichem_id = "CICHEM000201822", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_ivive_invivo_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("standard"), description = "Response view. Choose one of standard.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/ivive/invivo/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve in vitro to in vivo extrapolation results
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of standard.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Toxicokinetics endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_ivive_by_cichem_id(cichem_id = "CICHEM000201822", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_ivive_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("standard"), description = "Response view. Choose one of standard.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/ivive/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve the toxicokinetics summary
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Toxicokinetics endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_ivive_tk_exec_summary_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_ivive_tk_exec_summary_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}
