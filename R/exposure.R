#' Retrieve predicted emissions
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-emission-summary. Leave NULL to omit the query parameter.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_emission_predicted_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_emission_predicted_by_cichem_id <- function(cichem_id, projection = NULL) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-emission-summary"), description = "Response view. Choose one of detail, cipher-emission-summary. Leave NULL to omit the query parameter.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/emission/predicted/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve production and use data
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-emission-summary, cipher-prod-vol. Leave NULL to omit the query parameter.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_emission_production_use_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_emission_production_use_by_cichem_id <- function(cichem_id, projection = NULL) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-emission-summary", "cipher-prod-vol"), description = "Response view. Choose one of detail, cipher-emission-summary, cipher-prod-vol. Leave NULL to omit the query parameter.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/emission/production-use/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve emission records
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-emission-summary. Leave NULL to omit the query parameter.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_emission_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_emission_by_cichem_id <- function(cichem_id, projection = NULL) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-emission-summary"), description = "Response view. Choose one of detail, cipher-emission-summary. Leave NULL to omit the query parameter.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/emission/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve intake inferences
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of compact.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_intake_inferences_by_cichem_id(cichem_id = "CICHEM000201822", projection = "compact")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_intake_inferences_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("compact"), description = "Response view. Choose one of compact.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/intake/inferences/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve exposure pathways
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of compact.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_intake_pathways_by_cichem_id(cichem_id = "CICHEM000201822", projection = "compact")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_intake_pathways_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("compact"), description = "Response view. Choose one of compact.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/intake/pathways/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve the SEEM3 consensus distribution
#'
#' @noMd
#' @param projection Response view. Choose one of seem3-consensus-histo.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_intake_predictions(projection = "seem3-consensus-histo")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_intake_predictions <- function(projection) {
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("projection" = projection), list(projection = list(type = "string", enum = list("seem3-consensus-histo"), description = "Response view. Choose one of seem3-consensus-histo.")), .api_validation$body_value, c(projection = "query"))
  params <- base::list("projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/intake/predictions", path_params = base::list(), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve intake predictions and pathway estimates
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, seem3-consensus-path-tiles.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_intake_predictions_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_intake_predictions_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "seem3-consensus-path-tiles"), description = "Response view. Choose one of detail, seem3-consensus-path-tiles.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/intake/predictions/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve the intake overview
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_intake_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_intake_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/intake/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' List exposure media
#'
#' @noMd
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
# Generated with specmill; do not edit by hand.
get_exposure_media <- function() {
  params <- base::list()
  result <- api_request(method = "GET", path = "/exposure/media", path_params = base::list(), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve sample summaries by medium
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-smpl-smry-plot. Leave NULL to omit the query parameter.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_media_sample_summary_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_media_sample_summary_by_cichem_id <- function(cichem_id, projection = NULL) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-smpl-smry-plot"), description = "Response view. Choose one of detail, cipher-smpl-smry-plot. Leave NULL to omit the query parameter.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/media/sample-summary/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' List exposure media for a chemical
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_media_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_media_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/media/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve study detections and population groupings
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of detail, cipher-grp-pop-by-source, cipher-grp-pop-by-country. Leave NULL to omit the query parameter.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_media_study_detections_by_cichem_id(cichem_id = "CICHEM000201822", projection = "detail")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_media_study_detections_by_cichem_id <- function(cichem_id, projection = NULL) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("detail", "cipher-grp-pop-by-source", "cipher-grp-pop-by-country"), description = "Response view. Choose one of detail, cipher-grp-pop-by-source, cipher-grp-pop-by-country. Leave NULL to omit the query parameter.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/exposure/media/study-detections/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve consumer Chemical Data Reporting records
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_cdr_consumer_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_cdr_consumer_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Summarize consumer Chemical Data Reporting records
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_cdr_consumer_summary_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_cdr_consumer_summary_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve industrial Chemical Data Reporting records
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_cdr_industrial_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_cdr_industrial_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Summarize industrial Chemical Data Reporting records
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_cdr_industrial_summary_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_cdr_industrial_summary_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve reported functional uses
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_functional_collected_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_functional_collected_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/functional/collected/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve predicted functional uses
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_functional_predicted_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_functional_predicted_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/functional/predicted/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve chemical list occurrences
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_list_presence_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_list_presence_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/list-presence/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve product categories
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_product_category_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_product_category_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/product/category/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve product composition records
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_product_composition_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_product_composition_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/product/composition/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve the chemical use overview
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Exposure endpoints
#' @export
#' @examples
#' \dontrun{
#' get_exposure_use_by_cichem_id(cichem_id = "CICHEM000201822")
#' }
# Generated with specmill; do not edit by hand.
get_exposure_use_by_cichem_id <- function(cichem_id) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix.")), .api_validation$body_value, c(cichem_id = "path"))
  params <- base::list("cichem_id" = cichem_id)
  result <- api_request(method = "GET", path = "/exposure/use/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}
