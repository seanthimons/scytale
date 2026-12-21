#' List collection memberships for a chemical
#'
#' @noMd
#' @param cichem_id Chemical Insights chemical identifier with the CICHEM prefix.
#' @param projection Response view. Choose one of chemicaldetails, full, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Collections endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_collection_chemicals_by_cichem_id(cichem_id = "CICHEM000201822", projection = "chemicaldetails")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_collection_chemicals_by_cichem_id <- function(cichem_id, projection) {
  if (base::is.null(cichem_id)) base::stop("Required input: cichemId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("cichem_id" = cichem_id, "projection" = projection), list(cichem_id = list(type = "string", description = "Chemical Insights chemical identifier with the CICHEM prefix."), projection = list(type = "string", enum = list("chemicaldetails", "full", "cipher-chm-cols", "cipher-chm-cols-histo", "cipher-exp-cols", "cipher-exp-cols-histo", "cipher-hzd-cols", "cipher-hzd-cols-histo", "cipher-tk-cols", "cipher-tk-cols-histo"), description = "Response view. Choose one of chemicaldetails, full, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo.")), .api_validation$body_value, c(cichem_id = "path", projection = "query"))
  params <- base::list("cichem_id" = cichem_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/collection/chemicals/search/by-cichem-id/{cichemId}", path_params = base::list("cichemId" = params[["cichem_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' List chemicals in a collection
#'
#' @noMd
#' @param collection_id Use collectionId from the catalog. The row id can differ.
#' @param projection Response view. Choose one of chemicaldetails, full.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Collections endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_collection_chemicals_by_collection_id(collection_id = 856L, projection = "chemicaldetails")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_collection_chemicals_by_collection_id <- function(collection_id, projection) {
  if (base::is.null(collection_id)) base::stop("Required input: collectionId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("collection_id" = collection_id, "projection" = projection), list(collection_id = list(type = "integer", description = "Use collectionId from the catalog. The row id can differ."), projection = list(type = "string", enum = list("chemicaldetails", "full"), description = "Response view. Choose one of chemicaldetails, full.")), .api_validation$body_value, c(collection_id = "path", projection = "query"))
  params <- base::list("collection_id" = collection_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/collection/chemicals/search/by-collection-id/{collectionId}", path_params = base::list("collectionId" = params[["collection_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Browse the collection catalog, counts and chart data
#'
#' @noMd
#' @param projection Response view. Choose one of standard, full, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-hzd-thmb, cipher-tk-cols, cipher-tk-cols-histo, cipher-exp-thmb, cipher-tk-thmb.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Collections endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_collections(projection = "standard")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_collections <- function(projection) {
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("projection" = projection), list(projection = list(type = "string", enum = list("standard", "full", "cipher-chm-cols", "cipher-chm-cols-histo", "cipher-exp-cols", "cipher-exp-cols-histo", "cipher-hzd-cols", "cipher-hzd-cols-histo", "cipher-hzd-thmb", "cipher-tk-cols", "cipher-tk-cols-histo", "cipher-exp-thmb", "cipher-tk-thmb"), description = "Response view. Choose one of standard, full, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-hzd-thmb, cipher-tk-cols, cipher-tk-cols-histo, cipher-exp-thmb, cipher-tk-thmb.")), .api_validation$body_value, c(projection = "query"))
  params <- base::list("projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/collections", path_params = base::list(), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Look up a collection by its collection ID
#'
#' @noMd
#' @param collection_id Use collectionId from the catalog. The row id can differ.
#' @param projection Response view. Choose one of full, name.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Collections endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_collections_by_id(collection_id = 856L, projection = "full")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_collections_by_id <- function(collection_id, projection) {
  if (base::is.null(collection_id)) base::stop("Required input: collectionId")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("collection_id" = collection_id, "projection" = projection), list(collection_id = list(type = "integer", description = "Use collectionId from the catalog. The row id can differ."), projection = list(type = "string", enum = list("full", "name"), description = "Response view. Choose one of full, name.")), .api_validation$body_value, c(collection_id = "path", projection = "query"))
  params <- base::list("collection_id" = collection_id, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/collections/search/by-id/{collectionId}", path_params = base::list("collectionId" = params[["collection_id"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Look up a collection by name
#'
#' @noMd
#' @param name Collection name as plain text.
#' @param projection Response view. Choose one of full, name.
#' @return The decoded JSON response as nested R lists, or NULL for an empty body.
#' @family Collections endpoints
#' @export
#' @examples
#' \dontrun{
#' get_chemical_collections_by_name(name = "CIEXPO-Use: elasticizer", projection = "full")
#' }
# Generated with specmill; do not edit by hand.
get_chemical_collections_by_name <- function(name, projection) {
  if (base::is.null(name)) base::stop("Required input: name")
  if (base::is.null(projection)) base::stop("Required input: projection")
  .api_validation$parameter_values(base::list("name" = name, "projection" = projection), list(name = list(type = "string", description = "Collection name as plain text."), projection = list(type = "string", enum = list("full", "name"), description = "Response view. Choose one of full, name.")), .api_validation$body_value, c(name = "path", projection = "query"))
  params <- base::list("name" = name, "projection" = projection)
  if (base::is.character(params[["projection"]]) && base::any(!base::nzchar(params[["projection"]]))) base::stop("Empty query parameter: projection")
  result <- api_request(method = "GET", path = "/chemical/collections/search/by-name/{name}", path_params = base::list("name" = params[["name"]]), query = base::list("projection" = params[["projection"]]), body = NULL, request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}

#' Combine groups of chemical collections
#'
#' @noMd
#' @param body A list with collections, a list of groups of integer collection IDs. For example, list(collections = list(list(856L))).
#' @return A list of matching chemicals.
#' @family Collections endpoints
#' @export
# Generated with specmill; do not edit by hand.
post_chemical_collection_chemicals_integrate <- function(body) {
  if (base::missing(body)) base::stop("Required body")
  if (!base::missing(body)) {
    body <- base::tryCatch(.api_validation$body_value(body, list(type = "object", properties = list(collections = list(type = "array", items = list(type = "array", items = list(type = "integer")), description = "Groups of collectionId values, one nested array per group.")), required = list("collections"))), error = function(e) base::stop("Invalid body: ", base::conditionMessage(e), call. = FALSE))
    if (base::is.null(body)) body <- jsonlite::unbox(NA)
  }
  params <- base::list("body" = body)
  result <- api_request(method = "POST", path = "/chemical/collection/chemicals/integrate", path_params = base::list(), query = base::list(), body = params[["body"]], request_controls = list(timeout = 30L, max_retries = 0L, retry_writes = FALSE, throttle = list(capacity = 5L, fill_time_s = 1L)), server = list(url = "https://api.chemicalinsights.ul.org"))
  result
}
