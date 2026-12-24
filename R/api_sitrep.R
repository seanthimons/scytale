#' Report local client configuration and service checks
#'
#' Print a point-in-time situation report. Credential presence does not
#' establish validity. This function never logs in or refreshes tokens.
#' @param online Allow approved network checks. Defaults to FALSE. Dry-run
#'   mode always disables network checks. Approved checks use no credentials,
#'   request body, retry or redirect. A base URL HEAD tests reachability only.
#' @param log_file Optional explicit path to write the same report. By
#'   default no file is created.
#' @param show_paths Include file paths for local inspection only. Defaults to
#'   FALSE. Cannot be combined with log_file.
#' @return Invisibly, a list with timestamp, package and session information,
#'   credential presence and a checks data frame. Target sources are
#'   default, override or unresolved. URLs and credential values are omitted.
#'   A probe row identifies the API, service, component, method and purpose,
#'   with outcome, reason, HTTP status and elapsed milliseconds. Missing
#'   status means no HTTP response was recorded. The local_checks data frame
#'   contains client-defined offline checks, including file size in bytes
#'   when available. Presence and file access do not establish validity.
#' @details Probes run in batches of at most four with a five-second timeout
#'   each. A successful health route is a point-in-time observation. A
#'   reachability check cannot establish application health. Clients without
#'   an approved probe report a skipped check.
#' @examples
#' scytale_sitrep(online = FALSE)
#' @export
scytale_sitrep <- function(online = FALSE, log_file = NULL, show_paths = FALSE) {
  settings <- base::evalq(list(credentials = character(0), services = list(chemistry = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE, local_only = FALSE), collections = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE, local_only = FALSE), exposure = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE, local_only = FALSE), hazard = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE,
    local_only = FALSE), targeted_assays = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE, local_only = FALSE), toxicokinetics = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE, local_only = FALSE), cipher_health = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE, local_only = FALSE), figshare = list(api = "scytale", dry_env = "SCYTALE_DRY_RUN", source = "default", runtime = TRUE, local_only = FALSE)),
    probes = list(cipher_health = list(api = "scytale", services = "cipher_health", method = "GET", path = "/actuator/health", purpose = "health", targets = list(list(service = "cipher_health", server = list(url = "https://api.chemicalinsights.ul.org"), resolver = NULL, override = NULL))), figshare_versions = list(api = "scytale", services = "figshare", method = "GET", path = "/v2/articles/35297437/versions", purpose = "reachability only", targets = list(list(service = "figshare", server = list(url = "https://api.figshare.com"),
        resolver = NULL, override = NULL))))), envir = base::baseenv())
  package <- 'scytale'
  flag <- function(x) base::is.logical(x) && base::length(x) == 1L && !base::is.na(x)
  if (!flag(online)) base::stop('online must be TRUE or FALSE', call. = FALSE)
  if (!base::is.null(log_file) && !(base::is.character(log_file) &&
      base::length(log_file) == 1L && !base::is.na(log_file) && base::nzchar(log_file))) {
    base::stop('log_file must be one nonempty path', call. = FALSE)
  }
  if (!flag(show_paths)) base::stop('show_paths must be TRUE or FALSE', call. = FALSE)
  if (show_paths && !base::is.null(log_file)) {
    base::stop('show_paths is for local inspection only. Omit log_file.', call. = FALSE)
  }
  namespace <- base::parent.env(base::environment())
  quiet <- function(expr, fallback = NULL) {
    # R's message sink is not a stack. Explicitly restore the caller's sink,
    # including when a callback prints a caught error directly to stderr().
    previous <- base::getConnection(base::sink.number('message'))
    output <- base::textConnection(NULL, 'w', local = TRUE)
    base::on.exit({
      base::sink(previous, type = 'message')
      base::close(output)
    })
    base::sink(output, type = 'message')
    base::tryCatch(base::suppressMessages(base::suppressWarnings({
      utils::capture.output(value <- expr)
      value
    })), error = function(e) fallback)
  }
  valid_url <- function(url) {
    valid <- base::is.character(url) && base::length(url) == 1L && !base::is.na(url) &&
      base::grepl('^https?://([A-Za-z0-9.-]+|\\[[0-9A-Fa-f:]+\\])(:[0-9]+)?(/[^?#]*)?$', url) &&
      !base::grepl('[[:space:]{}\\\\]', url) && !base::grepl('%(?![0-9A-Fa-f]{2})', url, perl = TRUE)
    if (valid) valid <- !base::is.null(base::tryCatch(curl::curl_parse_url(url), error = function(e) NULL)) &&
      !base::grepl(':0$', base::sub('^https?://([^/]+).*$', '\\1', url))
    valid
  }
  local_target <- function (url)
  {
      host <- base::tolower(base::sub("[.]$", "", curl::curl_parse_url(url)$host))
      base::grepl("(^|[.])localhost$|[.]local$|^(0|127)[.]|^169[.]254[.]",
          host) || base::grepl("^\\[(::1?\\]|fe[89ab][0-9a-f]:)",
          host) || base::grepl("^\\[::(ffff:)?((0|127|169[.]254)[.]|([0-9a-f]{1,2}|7f[0-9a-f]{2}|a9fe):|[0-9a-f]{1,4}\\])",
          host)
  }
  session <- function(service) {
    key <- service$dry_env
    if (base::is.na(key)) {
      base::return(base::list(dry = NA, verbose = NA, target = 'unresolved', invalid = TRUE))
    }
    prefix <- base::tolower(base::sub('_DRY_RUN$', '', key))
    option <- function(name, default) base::getOption(base::paste0(prefix, '.', name), default)
    dry <- option('dry_run', base::tolower(base::Sys.getenv(key)) %in% base::c('true', '1', 'yes'))
    verbose <- option('run_verbose', FALSE)
    if (!flag(dry) || !flag(verbose)) {
      base::stop('dry_run and run_verbose options must be TRUE or FALSE', call. = FALSE)
    }
    controls <- option('request', base::list())
    target <- service$source
    local_only <- base::isTRUE(service$local_only)
    allowed <- base::c('base_url', 'timeout', 'max_retries', 'retry_writes', 'retry_policy',
                      'preserve_errors', 'throttle', 'error_hint', 'async')
    invalid <- !base::is.list(controls) || (base::length(controls) &&
      (base::is.null(base::names(controls)) || base::anyNA(base::names(controls)) ||
       base::anyDuplicated(base::names(controls)) ||
       base::length(base::setdiff(base::names(controls), allowed))))
    url <- if (!invalid) controls[['base_url']]
    if (!base::is.null(url) && !valid_url(url)) invalid <- TRUE
    if (invalid) target <- 'unresolved'
    else if (service$runtime && !base::is.null(url)) {
      target <- 'override'
      local_only <- local_target(url)
    }
    base::list(dry = base::isTRUE(dry), verbose = base::isTRUE(verbose), target = target,
               url = url, invalid = invalid, local_only = local_only)
  }
  sessions <- base::lapply(settings$services, session)
  field <- function(name, type) base::vapply(sessions, `[[`, type, name, USE.NAMES = FALSE)
  common <- function(values) if (base::length(base::unique(values)) == 1L) values[[1L]] else NA
  credentials <- base::data.frame(
    variable = settings$credentials,
    set = base::vapply(settings$credentials, function(key) base::nzchar(base::Sys.getenv(key)),
                       base::logical(1), USE.NAMES = FALSE)
  )
  checks <- base::data.frame(
    id = base::paste0('service.', base::names(sessions)),
    api = base::vapply(settings$services, `[[`, '', 'api', USE.NAMES = FALSE),
    service = base::names(sessions), component = NA_character_,
    method = NA_character_, purpose = NA_character_, target = field('target', ''),
    dry_run = field('dry', FALSE), verbose = field('verbose', FALSE),
    outcome = 'skipped', reason = 'No approved probe',
    http_status = NA_integer_, elapsed_ms = NA_real_
  )
  # No helper, auth, hooks, cache, retry or response decoder participates.
  resolve <- function(target, path) {
    state <- sessions[[target$service]]
    if (state$invalid) base::return(NULL)
    url <- state$url
    source <- 'override'
    if (base::is.null(url) && !base::is.null(target$resolver)) {
      spec <- target$resolver
      resolver <- base::get0(spec$name, envir = namespace, mode = 'function', inherits = FALSE)
      url <- quiet(resolver(spec$key, target$server))
      if (!valid_url(url)) base::return(NULL)
      if (!base::is.null(spec$relative) && base::nzchar(spec$relative)) {
        url <- base::paste0(base::sub('^(https?://[^/]+).*$', '\\1', url), spec$relative)
      }
    }
    if (base::is.null(url)) url <- target$override
    if (base::is.null(url)) {
      if (!base::is.null(target$server$diagnostic)) base::return(NULL)
      url <- target$server$url
      source <- 'default'
    }
    if (!valid_url(url)) base::return(NULL)
    if (!base::is.null(path)) url <- base::paste0(base::sub('/+$', '', url), path)
    parsed <- curl::curl_parse_url(url)
    port <- parsed$port
    if (base::identical(port, if (parsed$scheme == 'http') '80' else '443')) port <- NULL
    url <- base::paste0(parsed$scheme, '://', base::tolower(parsed$host),
                         if (!base::is.null(port)) base::paste0(':', port), parsed$path)
    base::list(url = url, source = source, local_only = local_target(url))
  }
  # Results contain only a status and duration. Drop incoming body chunks.
  fetch <- function(jobs) {
    pool <- curl::new_pool(total_con = 4L, host_con = 4L, multiplex = FALSE)
    results <- base::vector('list', base::length(jobs))
    launch <- function(i) {
      job <- jobs[[i]]
      start <- base::proc.time()[['elapsed']]
      finish <- function(status = NA_integer_, failed = FALSE, timeout = FALSE) {
        if (failed) {
          code <- quiet(curl::handle_data(handle)$status_code)
          if (base::length(code) == 1L && base::isTRUE(code > 0L)) status <- code
        }
        elapsed <- base::round(1000 * (base::proc.time()[['elapsed']] - start))
        results[[i]] <<- base::list(status = base::as.integer(status),
                                  elapsed = elapsed, failed = failed, timeout = timeout)
        base::invisible(NULL)
      }
      base::tryCatch({
        handle <- curl::new_handle(url = job$url, customrequest = job$method,
          nobody = job$method == 'HEAD', followlocation = FALSE, maxredirs = 0L,
          netrc = 0L, httpauth = 0L, proxy = '', fresh_connect = TRUE, forbid_reuse = TRUE,
          timeout_ms = 5000L, connecttimeout_ms = 5000L)
        curl::multi_add(handle, pool = pool, data = function(...) NULL,
          done = function(response) finish(response$status_code),
          fail = function(msg) finish(failed = TRUE,
            timeout = base::grepl('timed out|timeout', msg, ignore.case = TRUE)))
        handle
      }, error = function(e) finish())
    }
    # Isolated pools cannot dispatch other pending requests in this session.
    handles <- base::lapply(base::seq_along(jobs), launch)
    quiet(curl::multi_run(timeout = 5.25, pool = pool))
    for (i in base::seq_along(handles)) {
      if (base::is.null(results[[i]])) {
        code <- quiet(curl::handle_data(handles[[i]])$status_code)
        if (!base::isTRUE(code > 0L)) code <- NA_integer_
        quiet(curl::multi_cancel(handles[[i]]))
        results[[i]] <- base::list(status = code, elapsed = 5000, failed = TRUE, timeout = TRUE)
      }
    }
    results
  }
  classify <- function(result, method, purpose) {
    code <- result$status
    if (result$timeout) base::c('timeout', 'Five-second probe timeout')
    else if (base::is.na(code)) base::c('transport_error', 'No HTTP response')
    else if (result$failed) base::c('transport_error', 'Incomplete HTTP response')
    else if (code >= 200L && code < 300L) {
      if (purpose == 'health') base::c('healthy', 'Approved health route succeeded')
      else base::c('reachable', 'Reachability only, health unknown')
    } else if (code == 401L) base::c('authentication_required', 'Authentication required')
    else if (code == 403L) base::c('access_denied', 'Access denied')
    else if (code == 405L && method == 'HEAD') base::c('head_unsupported', 'HEAD not supported')
    else if (code == 429L) base::c('throttled', 'Rate limit reached')
    else if (code >= 500L) base::c('server_error', 'Server error')
    else if (code >= 300L && code < 400L) base::c('redirect', 'Redirect not followed')
    else base::c('http_error', 'Unexpected HTTP response')
  }
  jobs <- base::list()
  rows <- base::list()
  covered <- mixed <- base::character()
  for (id in base::names(settings$probes)) {
    probe <- settings$probes[[id]]
    ids <- probe$services
    covered <- base::union(covered, ids)
    selected <- checks[base::match(ids, checks$service), , drop = FALSE]
    row <- base::data.frame(
      id = base::paste0('probe.', id), api = probe$api,
      service = if (base::length(ids)) base::paste(ids, collapse = ',') else probe$api,
      component = id, method = probe$method, purpose = probe$purpose,
      target = 'unresolved', dry_run = common(selected$dry_run),
      verbose = common(selected$verbose), outcome = 'skipped',
      reason = 'Unresolved target', http_status = NA_integer_, elapsed_ms = NA_real_
    )
    if (base::length(ids) > 1L && (base::is.na(row$dry_run) || base::is.na(row$verbose))) {
      mixed <- base::union(mixed, ids)
    }
    sources <- base::unique(selected$target)
    local_only <- base::any(base::vapply(sessions[ids], function(x) base::isTRUE(x$local_only), FALSE))
    if (base::length(sources) == 1L && !local_only) row$target <- sources
    if (!base::is.null(probe$blocked)) {
      row$reason <- probe$blocked
    } else if (!online) {
      row$reason <- 'Offline'
    } else if (base::any(selected$dry_run %in% TRUE)) {
      row$reason <- 'Dry run'
    } else if (!base::anyNA(selected$dry_run)) {
      resolved <- base::lapply(probe$targets, function(target) quiet(resolve(target, probe$path)))
      if (!base::any(base::vapply(resolved, base::is.null, base::logical(1)))) {
        urls <- base::unique(base::vapply(resolved, `[[`, '', 'url'))
        sources <- base::unique(base::vapply(resolved, `[[`, '', 'source'))
        if (base::length(urls) != 1L) {
          row$reason <- 'Ambiguous targets'
          row$target <- 'unresolved'
        } else if (resolved[[1L]]$local_only) {
          row$reason <- 'Local-only target'
          row$target <- 'unresolved'
        } else {
          row$target <- if (base::length(sources) == 1L) sources else 'override'
          url <- urls[[1L]]
          key <- base::paste(probe$method, url)
          jobs[[key]] <- base::list(url = url, method = probe$method, ids = base::c(jobs[[key]]$ids, id))
        }
      } else row$target <- 'unresolved'
    }
    rows[[id]] <- row
  }
  if (base::length(jobs)) {
    indices <- base::seq_along(jobs)
    for (batch in base::split(indices, base::ceiling(indices / 4))) {
      results <- fetch(jobs[batch])
      for (i in base::seq_along(batch)) {
        for (id in jobs[[batch[[i]]]]$ids) {
          row <- rows[[id]]
          result <- results[[i]]
          status <- classify(result, row$method, row$purpose)
          row$outcome <- status[[1L]]
          row$reason <- status[[2L]]
          row$http_status <- result$status
          row$elapsed_ms <- result$elapsed
          rows[[id]] <- row
        }
      }
    }
  }
  checks$reason[checks$service %in% mixed] <- 'See component checks'
  checks <- base::rbind(checks[!checks$service %in% base::setdiff(covered, mixed), , drop = FALSE],
                        base::do.call(base::rbind, base::unname(rows)))
  base::rownames(checks) <- NULL
  # Client code returns descriptors, never text to print or log.
  local_checks <- function() {
    result <- function(id, outcome, reason, kind = NA_character_, size = NA_real_,
                       path = NA_character_) {
      base::data.frame(id = base::paste0('local.', id), kind = kind, outcome = outcome,
                       reason = reason, size_bytes = size, path = path)
    }
    failed <- base::new.env(parent = base::emptyenv())
    factory <- base::get0('.sitrep_checks', envir = namespace, mode = 'function', inherits = FALSE)
    registry <- quiet(factory(), failed)
    if (base::identical(registry, failed)) {
      base::return(result('#registry', 'error', 'Local check registration failed'))
    }
    if (!base::is.list(registry) || base::is.object(registry)) {
      base::return(result('#registry', 'invalid', 'Expected a named list of local checks'))
    }
    if (!base::length(registry)) base::return(result('', '', '')[0L, ])
    ids <- base::names(registry)
    duplicate <- base::duplicated(ids) | base::duplicated(ids, fromLast = TRUE)
    file_result <- function(id, path) {
      if (base::is.null(path) || (base::is.character(path) && base::length(path) == 1L &&
          (base::is.na(path) || !base::nzchar(path)))) {
        base::return(result(id, 'unset', 'Database path is unset', 'file'))
      }
      # Do not echo URIs, connection strings or network paths even with show_paths.
      if (!base::is.character(path) || base::length(path) != 1L ||
          base::grepl('^[/\\\\]{2}|[:?#=;|[:cntrl:]]', base::sub('^[A-Za-z]:[/\\\\]', '', path))) {
        base::return(result(id, 'invalid', 'Expected a local file path'))
      }
      path <- base::path.expand(path[[1L]])
      shown <- if (show_paths) path else NA_character_
      if (!base::file.exists(path)) {
        base::return(result(id, 'missing', 'File does not exist', 'file', path = shown))
      }
      info <- base::file.info(path, extra_cols = FALSE)
      if (!base::isFALSE(info$isdir)) {
        base::return(result(id, 'unreadable', 'Expected a regular file', 'file', path = shown))
      }
      if (base::file.access(path, 4L) != 0L) {
        base::return(result(id, 'unreadable', 'File is not readable', 'file', info$size, shown))
      }
      result(id, 'readable', 'File is readable', 'file', info$size, shown)
    }
    inspect <- function(i) {
      id <- ids[[i]]
      index <- base::paste0('#', i)
      if (base::is.null(id) || base::is.na(id) || !base::grepl('^[A-Za-z][A-Za-z0-9_.-]*$', id)) {
        base::return(result(index, 'invalid', 'Expected a simple local check name'))
      }
      if (duplicate[[i]]) base::return(result(index, 'invalid', 'Duplicate local check name'))
      if (base::grepl('^(service|probe|local)[.]', id) || id %in% checks$id) {
        base::return(result(index, 'invalid', 'Reserved check name'))
      }
      check <- registry[[i]]
      if (!base::is.function(check) || base::length(base::formals(check))) {
        base::return(result(id, 'invalid', 'Expected a function without arguments'))
      }
      value <- quiet(check(), failed)
      if (base::identical(value, failed)) base::return(result(id, 'error', 'Local check failed'))
      invalid <- result(id, 'invalid', 'Expected one file, env or flag result')
      if (!base::is.list(value) || base::is.object(value) || base::length(value) != 1L) {
        base::return(invalid)
      }
      kind <- base::names(value)
      input <- value[[1L]]
      if (base::is.object(input)) base::return(invalid)
      if (base::identical(kind, 'file')) base::return(file_result(id, input))
      if (base::identical(kind, 'env') && base::is.character(input) &&
          base::length(input) == 1L && !base::is.na(input) &&
          base::grepl('^[A-Za-z_][A-Za-z0-9_]*$', input)) {
        set <- base::nzchar(base::Sys.getenv(input[[1L]]))
        base::return(result(id, if (set) 'set' else 'unset', 'Presence only', 'env'))
      }
      if (base::identical(kind, 'flag') && flag(input)) {
        base::return(result(id, if (input) 'pass' else 'fail', 'Local condition', 'flag'))
      }
      invalid
    }
    rows <- base::lapply(base::seq_along(registry), function(i) {
      quiet(inspect(i), result(base::paste0('#', i), 'error', 'Local check failed'))
    })
    base::do.call(base::rbind, rows)
  }
  local <- local_checks()
  version <- if (base::isNamespace(namespace)) {
    base::unname(base::getNamespaceVersion(namespace))
  } else 'development'
  report <- base::list(
    timestamp = base::format(base::Sys.time(), '%Y-%m-%dT%H:%M:%SZ', tz = 'UTC'),
    package = package, version = version, r_version = base::R.version.string,
    platform = base::R.version$platform, dry_run = common(field('dry', FALSE)),
    verbose = common(field('verbose', FALSE)), credentials = credentials, checks = checks,
    local_checks = local
  )
  lines <- base::c(
    base::paste(package, 'situation report', report$timestamp),
    base::paste('Version', version, '|', report$r_version, '|', report$platform),
    base::paste('Dry run', report$dry_run, '| Verbose', report$verbose),
    'Credentials (presence only, validity unknown)',
    if (base::nrow(credentials)) {
      base::paste(' ', credentials$variable, base::ifelse(credentials$set, 'set', 'unset'))
    } else '  None configured',
    'Service checks',
    base::vapply(base::seq_len(base::nrow(checks)), function(i) {
      row <- checks[i, ]
      parts <- base::c(
        row$id,
        if (!base::is.na(row$component)) {
          group <- if (row$api == row$service) row$api else base::paste0(row$api, ' [', row$service, ']')
          base::c(group, base::paste(row$method, row$purpose))
        },
        row$target,
        base::paste(row$outcome, '-', row$reason),
        if (!base::is.na(row$http_status)) base::paste('HTTP', row$http_status),
        if (!base::is.na(row$elapsed_ms)) base::paste(row$elapsed_ms, 'ms'),
        if (base::is.na(report$dry_run) || base::is.na(report$verbose)) {
          base::paste('Dry run', row$dry_run, '| Verbose', row$verbose)
        }
      )
      base::paste0('  ', base::paste(parts, collapse = ' | '))
    }, base::character(1)),
    if (base::nrow(local)) {
      base::c('Local checks', base::vapply(base::seq_len(base::nrow(local)), function(i) {
        row <- local[i, ]
        parts <- base::c(row$id, base::paste(row$outcome, '-', row$reason),
          if (!base::is.na(row$size_bytes)) base::paste(base::sprintf('%.0f', row$size_bytes), 'bytes'),
          if (!base::is.na(row$path)) row$path)
        base::paste0('  ', base::paste(parts, collapse = ' | '))
      }, base::character(1)))
    }
  )
  base::writeLines(lines)
  if (!base::is.null(log_file)) {
    base::tryCatch(base::suppressWarnings(base::writeLines(lines, log_file)),
      error = function(e) base::stop('Cannot write situation report', call. = FALSE))
  }
  base::invisible(report)
}
