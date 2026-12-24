test_that('the sitrep is offline by default and only logs on request', {
  root <- withr::local_tempdir()
  withr::local_dir(root)
  withr::local_options(list(scytale.dry_run = FALSE, scytale.request = NULL))
  console <- capture.output(report <- scytale_sitrep())
  expect_identical(list.files(all.files = TRUE, no.. = TRUE), character())
  expect_identical(report$package, 'scytale')
  expect_identical(report$version, as.character(utils::packageVersion('scytale')))
  probes <- subset(report$checks, !is.na(component))
  expect_identical(probes$id, c('probe.cipher_health', 'probe.figshare_versions'))
  expect_identical(probes$purpose, c('health', 'reachability only'))
  expect_true(all(probes$target == 'default'))
  expect_true(all(probes$reason == 'Offline'))
  expect_true(all(is.na(report$checks$http_status)))
  expect_true(any(grepl('scytale situation report', console, fixed = TRUE)))
  logged <- capture.output(scytale_sitrep(log_file = 'report.txt'))
  expect_identical(readLines('report.txt'), logged)
})

test_that('dry run suppresses both probes and keeps request settings private', {
  withr::local_options(list(
    scytale.dry_run = TRUE, scytale.run_verbose = TRUE,
    scytale.request = list(base_url = 'https://private.example.org/secret')
  ))
  console <- capture.output(report <- scytale_sitrep(online = TRUE))
  expect_true(report$dry_run)
  expect_true(report$verbose)
  probes <- subset(report$checks, !is.na(component))
  expect_true(all(probes$reason == 'Dry run'))
  expect_true(all(probes$target == 'override'))
  expect_true(all(is.na(probes$http_status)))
  expect_false(any(grepl('private|secret', c(console, capture.output(str(report))))))
})

test_that('the report lists optional database packages without requiring them', {
  invisible(capture.output(report <- scytale_sitrep()))
  checks <- report$local_checks
  for (pkg in c('DBI', 'duckdb', 'dplyr', 'dbplyr')) {
    version <- tryCatch(as.character(utils::packageVersion(pkg)), error = function(e) 'missing')
    id <- paste0('local.', pkg, '-', version)
    expect_true(id %in% checks$id)
    if (version == 'missing') expect_identical(checks$outcome[checks$id == id], 'fail')
  }
})

test_that('database checks use file metadata and hide paths unless requested', {
  root <- withr::local_tempdir()
  files <- file.path(root, c('private-first.duckdb', 'private-missing.duckdb'))
  writeBin(as.raw(1:4), files[1])
  withr::local_options(list(scytale.sitrep_files = stats::setNames(files, c('private', 'second'))))
  log <- file.path(root, 'report.txt')
  console <- capture.output(report <- scytale_sitrep(log_file = log))
  rows <- subset(report$local_checks, kind == 'file')
  expect_identical(rows$outcome, c('readable', 'missing'))
  expect_equal(rows$size_bytes, c(4, NA))
  expect_true(all(is.na(rows$path)))
  expect_false(any(grepl('private', c(console, readLines(log), capture.output(str(report))))))
  invisible(capture.output(shown <- scytale_sitrep(show_paths = TRUE)))
  expect_identical(subset(shown$local_checks, kind == 'file')$path, files)
  expect_error(scytale_sitrep(log_file = log, show_paths = TRUE), 'Omit log_file')
})
