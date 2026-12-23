test_that('connection inputs are unambiguous and never start a ZIP download', {
  httr2::local_mocked_responses(function(req) {
    stop('Unexpected network request')
  })
  expect_error(cipher_connect(), 'exactly one')
  expect_error(cipher_connect('source/citk', path = 'file'), 'exactly one')
  expect_error(cipher_connect('source'), 'source/')
  expect_error(cipher_connect('platform/cichem_views'), 'cipher_download')
  expect_error(
    cipher_connect(c('source/citk', 'source/ciexpo_media')),
    'one nonempty'
  )
  expect_error(cipher_connect(path = ''), 'one nonempty')
  expect_error(cipher_connect(path = tempdir()), 'does not exist')
  expect_error(cipher_connect(path = 'local.duckdb', version = 1), 'only used')
  path <- tempfile(fileext = '.duckdb')
  expect_error(cipher_connect(path = path), 'does not exist')
  expect_false(file.exists(path))
  zip <- withr::local_tempfile(fileext = '.zip')
  file.create(zip)
  expect_error(cipher_connect(path = zip), 'Extract the ZIP')
})

make_test_database <- function(path) {
  con <- DBI::dbConnect(duckdb::duckdb(), dbdir = path)
  on.exit(DBI::dbDisconnect(con))
  DBI::dbExecute(con, 'CREATE SCHEMA ciexpo_media')
  DBI::dbExecute(
    con,
    paste(
      'CREATE TABLE ciexpo_media.chemicals AS',
      "SELECT 'CICHEM000201822' AS cichem_id, 'Bisphenol A' AS preferred_name"
    )
  )
  path
}

test_that('a local database opens offline and read-only with a safely quoted path', {
  skip_if_not_installed('DBI')
  skip_if_not_installed('duckdb')
  httr2::local_mocked_responses(function(req) {
    stop('Unexpected network request')
  })
  path <- make_test_database(file.path(
    withr::local_tempdir(),
    "Sean's data.duckdb"
  ))
  con <- cipher_connect(path = path)
  tryCatch(
    {
      expect_true(DBI::dbIsValid(con))
      rows <- DBI::dbGetQuery(
        con,
        'SELECT preferred_name FROM ciexpo_media.chemicals'
      )
      expect_identical(rows$preferred_name, 'Bisphenol A')
      expect_error(
        DBI::dbExecute(con, 'DELETE FROM src.ciexpo_media.chemicals'),
        'read-only'
      )
      expect_error(
        DBI::dbExecute(con, 'CREATE TABLE test (a INT)'),
        'read-only'
      )
    },
    finally = DBI::dbDisconnect(con)
  )
  expect_false(DBI::dbIsValid(con))
})

test_that('remote selection resolves only the pinned source and uses the same SQL', {
  skip_if_not_installed('DBI')
  skip_if_not_installed('duckdb')
  path <- make_test_database(file.path(withr::local_tempdir(), 'media.duckdb'))
  # Stand in for the remote file with a real, small DuckDB fixture.
  local_mocked_bindings(
    cipher_databases = function(dataset, version) {
      expect_identical(dataset, 'source/ciexpo_media')
      expect_identical(version, 2)
      data.frame(download_url = path)
    },
    fetch_file = function(...) stop('Unexpected download')
  )
  con <- cipher_connect('source/ciexpo_media', version = 2)
  withr::defer(DBI::dbDisconnect(con))
  result <- DBI::dbGetQuery(
    con,
    'SELECT preferred_name FROM ciexpo_media.chemicals'
  )
  expect_identical(result$preferred_name, 'Bisphenol A')
  expect_true(
    DBI::dbGetQuery(
      con,
      "SELECT readonly FROM duckdb_databases() WHERE database_name = 'src'"
    )$readonly
  )
})

test_that('cipher_tbl supports lazy dplyr queries on a read-only connection', {
  skip_if_not_installed('duckdb')
  skip_if_not_installed('dplyr')
  skip_if_not_installed('dbplyr')
  path <- make_test_database(file.path(withr::local_tempdir(), 'media.duckdb'))
  con <- cipher_connect(path = path)
  withr::defer(DBI::dbDisconnect(con))

  chemicals <- cipher_tbl(con, 'ciexpo_media', 'chemicals')
  query <- chemicals |>
    dplyr::filter(cichem_id == 'CICHEM000201822') |>
    dplyr::select(preferred_name)
  expect_s3_class(query, 'tbl_lazy')
  expect_identical(dplyr::collect(query)$preferred_name, 'Bisphenol A')
})

test_that('cipher_tbl requires one schema and table name and an open connection', {
  skip_if_not_installed('duckdb')
  skip_if_not_installed('dplyr')
  skip_if_not_installed('dbplyr')
  path <- make_test_database(file.path(withr::local_tempdir(), 'media.duckdb'))
  con <- cipher_connect(path = path)
  tryCatch({
    expect_error(cipher_tbl(con, ' ', 'chemicals'), 'schema must be one nonempty')
    expect_error(cipher_tbl(con, 'ciexpo_media', c('a', 'b')), 'table must be one nonempty')
  }, finally = DBI::dbDisconnect(con))
  expect_error(cipher_tbl(con, 'ciexpo_media', 'chemicals'), 'open DuckDB connection')
})
