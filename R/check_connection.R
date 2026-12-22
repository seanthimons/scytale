#' Check connectivity to the CIPHER API
#'
#' Query the CIPHER API's Spring Boot health endpoint at
#' \code{/actuator/health}. The request uses the configured API base URL
#' and defaults to a five-second timeout and zero retries. A successful
#' check reflects the health endpoint's status at the time of the request.
#'
#' @return A one-row data frame with \code{ok}, \code{http_status},
#'   \code{status}, and \code{message}. \code{ok} is TRUE when the endpoint
#'   returns a 2xx response and reports \code{UP}. \code{http_status} is NA
#'   on a transport failure. \code{status} is NA if the response has no
#'   usable health status. \code{message} describes request or response
#'   problems when applicable. In dry-run mode, returns a prepared
#'   \code{httr2_request} without contacting the server.
#' @seealso \code{\link{scytale_dry_run}}, \code{\link{scytale_run_verbose}}
#' @examples
#' \dontrun{
#' cipher_check_connection()
#' }
#' @export
cipher_check_connection <- function() {
  result <- tryCatch(
    api_request(
      method = 'GET', path = '/actuator/health', path_params = list(),
      query = list(), body = NULL,
      request_controls = list(timeout = 5, max_retries = 0L),
      response_policy = function(response, context, decode) {
        body <- tryCatch(decode(check_status = FALSE), error = function(e) NULL)
        status <- if (is.list(body)) body[['status']]
        if (!is.character(status) || length(status) != 1L ||
            is.na(status) || !nzchar(trimws(status))) {
          status <- NA_character_
        }

        http_ok <- context$status >= 200L && context$status < 300L
        message <- if (!http_ok) {
          paste('Health endpoint returned HTTP', context$status)
        } else if (is.na(status)) {
          'Response did not include a valid health status'
        } else {
          NA_character_
        }
        list(
          ok = http_ok && identical(status, 'UP'),
          http_status = context$status,
          status = status,
          message = message
        )
      }
    ),
    specmill_call_error = function(e) stop(e),
    error = function(e) {
      list(
        ok = FALSE, http_status = NA_integer_, status = NA_character_,
        message = conditionMessage(e)
      )
    }
  )
  if (inherits(result, 'httr2_request')) {
    return(result)
  }

  as.data.frame(result)
}
