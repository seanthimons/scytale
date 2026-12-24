# Client-owned offline checks. Read package metadata without loading DuckDB.
.sitrep_checks <- function() {
  packages <- c(
    'curl', 'digest', 'httr2', 'jsonlite', 'zip', 'DBI', 'duckdb', 'dplyr', 'dbplyr'
  )
  minimum <- c(httr2 = '1.3.0', zip = '3.0.0', duckdb = '1.4.0')
  versions <- lapply(packages, function(pkg) {
    tryCatch(utils::packageVersion(pkg), error = function(e) NULL)
  })
  labels <- vapply(versions, function(x) {
    if (is.null(x)) 'missing' else as.character(x)
  }, character(1))
  checks <- Map(function(pkg, version) {
    function() {
      ok <- !is.null(version) && (!pkg %in% names(minimum) || version >= minimum[[pkg]])
      list(flag = ok)
    }
  }, packages, versions)
  names(checks) <- paste(packages, labels, sep = '-')

  # Only inspect explicitly selected files. Never use a path or its name as an ID.
  files <- getOption('scytale.sitrep_files')
  if (!length(files)) return(checks)
  if (!is.character(files)) files <- list(files)
  databases <- lapply(files, function(path) function() list(file = path))
  names(databases) <- paste0('database', seq_along(databases))
  c(checks, databases)
}
