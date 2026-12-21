#' Look up chemical details by CICHEM ID
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of standard, full.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_details_by_cichem_id(cichem_id = "CICHEM000201822", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_details_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("standard", "full"), description = "Response view. Choose one of standard, full.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/details/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Look up chemical details by CICOMP ID
#'
#' @noMd
#' @param cicomp_id Compound ID from chemical details with the CICOMP prefix.
#' @param projection Response view. Choose one of standard, full.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_details_by_cicomp_id(cicomp_id = "CICOMP000001826", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_details_by_cicomp_id <- function(cicomp_id, projection) {
  if (base::is.null(cicomp_id)) base::stop("Required input: cicompId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cicomp_id" = cicomp_id, "projection" = projection), list(cicomp_id = list(type = "string", description = "Compound ID from chemical details with the CICOMP prefix."), projection = list(type = "string", enum = list("standard", "full"), description = "Response view. Choose one of standard, full.")), .api_validation$body_value, c(cicomp_id = "path", projection = "query"))
  params <- base::list("cicomp_id" = cicomp_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/details/search/by-cicomp-id/{cicompId}", path_params = base::list("cicompId" = params[["cicomp_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' List identifier types
#'
#' @noMd
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
# Generated with specmill; do not edit by hand.
get_chemical_identifier_types <- function() {
  params <- base::list()
  result <- api_request(method = "GET", path = "/chemical/identifier-types", path_params = base::list(), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve a chemical's identifiers and synonyms
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of header, synonyms, full.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_identifiers_by_cichem_id(cichem_id = "CICHEM000201822", projection = "header")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_identifiers_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("header", "synonyms", "full"), description = "Response view. Choose one of header, synonyms, full.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/identifiers/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Download the chemical structure as a PNG
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param type Image format. Use png.
#' @return PNG image bytes as a raw vector.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_image_by_cichem_id(cichem_id = "CICHEM000201822", type = "png")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_image_by_cichem_id <- function(cichem_id, type) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(type)) base::stop("Required input: type")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "type" = type), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), type = list(type = "string", enum = list("png"), description = "Image format. Use png.")), .api_validation$body_value, c(cichem_id = "path", type = "query"))
  params <- base::list("cichem_id" = cichem_id, "type" = type)
  if (base::is.character(params[["type"]]) && base::any(!base::nzchar(params[["type"]]))) base::stop("Empty query parameter: type")
  result <- api_request(method = "GET", path = "/chemical/image/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("type" = params[["type"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Retrieve chemical properties
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of cipher-chem-props.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_properties_by_cichem_id(cichem_id = "CICHEM000201822", projection = "cipher-chem-props")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_properties_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("cipher-chem-props"), description = "Response view. Choose one of cipher-chem-props.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/properties/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' List quality control levels
#'
#' @noMd
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
# Generated with specmill; do not edit by hand.
get_chemical_qc_level <- function() {
  params <- base::list()
  result <- api_request(method = "GET", path = "/chemical/qc-level", path_params = base::list(), query = base::list(), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Search for a substring in chemical names or identifiers
#'
#' @noMd
#' @param query Chemical name or identifier, supplied as plain text.
#' @param projection Response view. Choose one of standard, full.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_search_contain(query = "80-05-7", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_search_contain <- function(query, projection) {
  if (base::is.null(query)) base::stop("Required input: query")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("query" = query, "projection" = projection), list(query = list(type = "string", description = "Chemical name or identifier, supplied as plain text."), projection = list(type = "string", enum = list("standard", "full"), description = "Response view. Choose one of standard, full.")), .api_validation$body_value, c(query = "path", projection = "query"))
  params <- base::list("query" = query, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/search/contain/{query}", path_params = base::list("query" = params[["query"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Search for an exact chemical name or identifier
#'
#' @noMd
#' @param query Chemical name or identifier, supplied as plain text.
#' @param projection Response view. Choose one of standard, full.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_search_equal(query = "80-05-7", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_search_equal <- function(query, projection) {
  if (base::is.null(query)) base::stop("Required input: query")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("query" = query, "projection" = projection), list(query = list(type = "string", description = "Chemical name or identifier, supplied as plain text."), projection = list(type = "string", enum = list("standard", "full"), description = "Response view. Choose one of standard, full.")), .api_validation$body_value, c(query = "path", projection = "query"))
  params <- base::list("query" = query, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/search/equal/{query}", path_params = base::list("query" = params[["query"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Search for a chemical name or identifier by prefix
#'
#' @noMd
#' @param query Chemical name or identifier, supplied as plain text.
#' @param projection Response view. Choose one of standard, full.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Chemistry endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_search_start_with(query = "80-05-7", projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_search_start_with <- function(query, projection) {
  if (base::is.null(query)) base::stop("Required input: query")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("query" = query, "projection" = projection), list(query = list(type = "string", description = "Chemical name or identifier, supplied as plain text."), projection = list(type = "string", enum = list("standard", "full"), description = "Response view. Choose one of standard, full.")), .api_validation$body_value, c(query = "path", projection = "query"))
  params <- base::list("query" = query, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/search/start-with/{query}", path_params = base::list("query" = params[["query"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}
