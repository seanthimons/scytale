#' Retrieve hazard assessments and cancer potency estimates
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-exec-summary, noncancer-assessments, assessments-cancer-potency, detail.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_assessments_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-exec-summary")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_assessments_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-exec-summary", "noncancer-assessments", "assessments-cancer-potency", "detail"), description = "Response view. Choose one of cipher-exec-summary, noncancer-assessments, assessments-cancer-potency, detail.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/assessments/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve carcinogenicity classifications
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_carcinogenic_classifications_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_carcinogenic_classifications_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve in vivo study summaries by outcome
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-exec-summary, detail, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_in_vivo_summaries_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-exec-summary")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_in_vivo_summaries_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-exec-summary", "detail", "in-vivo-human", "in-vivo-dose-response", "in-vivo-endocrine-screening", "in-vivo-mortality-response"), description = "Response view. Choose one of cipher-exec-summary, detail, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve CATMoS model predictions
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-catmos.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_models_catmos_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-catmos")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_models_catmos_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-catmos"), description = "Response view. Choose one of cipher-catmos.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/models/catmos/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve CoMPARA model predictions
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-compara.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_models_compara_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-compara")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_models_compara_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-compara"), description = "Response view. Choose one of cipher-compara.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/models/compara/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve the hazard model summary
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_models_exec_summary_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_models_exec_summary_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/hazard/models/exec-summary/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve ToxCast androgen receptor model results
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-toxcast-ar.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_models_toxcast_ar_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-toxcast-ar")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_models_toxcast_ar_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-toxcast-ar"), description = "Response view. Choose one of cipher-toxcast-ar.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve ToxCast estrogen receptor model results
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-toxcast-er.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_models_toxcast_er_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-toxcast-er")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_models_toxcast_er_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-toxcast-er"), description = "Response view. Choose one of cipher-toxcast-er.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/models/toxcast/er/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve high-throughput phenotypic profiling categories
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of summary, detail.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_profiling_htpp_category_by_cichem_id(cichem_id = "CICHEM000201822", projection = "summary")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_profiling_htpp_category_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("summary", "detail"), description = "Response view. Choose one of summary, detail.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve high-throughput phenotypic profiling features
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-htpp-feature.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_profiling_htpp_feature_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_profiling_htpp_feature_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-htpp-feature"), description = "Response view. Choose one of detail, cipher-htpp-feature.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve phenotypic profiling points of departure
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-pod.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_profiling_htpp_pod_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_profiling_htpp_pod_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-pod"), description = "Response view. Choose one of detail, cipher-pod.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve transcriptomic points of departure
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-httr-pod.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_profiling_httr_pod_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_profiling_httr_pod_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-httr-pod"), description = "Response view. Choose one of detail, cipher-httr-pod.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve transcriptomic signatures
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-httr-signature, detail.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_profiling_httr_signature_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-httr-signature")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_profiling_httr_signature_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-httr-signature", "detail"), description = "Response view. Choose one of cipher-httr-signature, detail.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve skin sensitization records
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of summary, detail.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Hazard endpoints
#' @export
#' @examples
#' \dontrun{
#' get_hazard_skin_sensitization_by_cichem_id(cichem_id = "CICHEM000201822", projection = "summary")
#' }
# Generated with specmill; do not edit by hand.
get_hazard_skin_sensitization_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("summary", "detail"), description = "Response view. Choose one of summary, detail.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/hazard/skin-sensitization/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}
