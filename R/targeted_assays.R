#' Retrieve bioactivity by assay list or tissue
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-potency-assay-list, cipher-potency-tissue.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Targeted assays endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_targeted_assays_bioactivity_assay_list_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-potency-assay-list")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_targeted_assays_bioactivity_assay_list_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-potency-assay-list", "cipher-potency-tissue"), description = "Response view. Choose one of cipher-potency-assay-list, cipher-potency-tissue.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve representative multi-concentration sample data
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-mbc-dist-histo.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Targeted assays endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_targeted_assays_bioactivity_mc_representative_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-mbc-dist-histo")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_targeted_assays_bioactivity_mc_representative_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-mbc-dist-histo"), description = "Response view. Choose one of cipher-mbc-dist-histo.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve the multi-concentration median AC50 summary
#'
#' @noMd
#' @param projection Response view. Choose one of cipher-mc-sum-med-ac50.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Targeted assays endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_targeted_assays_bioactivity_mc_summary(projection = "cipher-mc-sum-med-ac50")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_targeted_assays_bioactivity_mc_summary <- function(projection) {
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("projection" = projection), list(projection = list(type = "string", enum = list("cipher-mc-sum-med-ac50"), description = "Response view. Choose one of cipher-mc-sum-med-ac50.")), .api_validation$body_value, c(projection = "query"))
  params <- base::list("projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/targeted-assays/bioactivity/mc/summary", path_params = base::list(), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve minimum bioactivity
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Targeted assays endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_targeted_assays_bioactivity_minimum_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_targeted_assays_bioactivity_minimum_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve bioactivity and potency details
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-potency-details, detail.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Targeted assays endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_targeted_assays_bioactivity_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-potency-details")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_targeted_assays_bioactivity_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-potency-details", "detail"), description = "Response view. Choose one of cipher-potency-details, detail.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve assay list activity and coverage summaries
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-lst-cov-histo, cipher-lst-active-histo.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Targeted assays endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_targeted_assays_bioactivity_summary_assay_list_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-lst-cov-histo")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_targeted_assays_bioactivity_summary_assay_list_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-lst-cov-histo", "cipher-lst-active-histo"), description = "Response view. Choose one of cipher-lst-cov-histo, cipher-lst-active-histo.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve targeted assay bioactivity summaries
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-ta-exec-sum, cipher-assay-summary.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Targeted assays endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_targeted_assays_bioactivity_summary_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-ta-exec-sum")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_targeted_assays_bioactivity_summary_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-ta-exec-sum", "cipher-assay-summary"), description = "Response view. Choose one of cipher-ta-exec-sum, cipher-assay-summary.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}
