lookup_fixture <- function(path) {
  skip_if_not_installed('DBI')
  skip_if_not_installed('duckdb')
  con <- DBI::dbConnect(
    duckdb::duckdb(),
    dbdir = path,
    config = list(threads = '2')
  )
  on.exit(DBI::dbDisconnect(con))
  DBI::dbExecute(con, 'CREATE SCHEMA cichem_views')
  # Cross the two sets of keys so an accidental join on id returns wrong names.
  DBI::dbExecute(
    con,
    "
    CREATE TABLE cichem_views.mv_chemical_compounds AS
    SELECT * FROM (VALUES
      (2, 1, 'CICHEM000201822', 'CICOMP000001826', 'Bisphenol A', NULL, 'IISBACLAFKSPIT-UHFFFAOYSA-N'),
      (1, 2, 'CICHEM000000002', NULL, 'Second', 'Systematic name', NULL),
      (3, 3, 'CICHEM000000003', NULL, 'No identifiers', NULL, NULL)
    ) AS t(id, chemical_id, cichem_id, cicomp_id, primary_name, systematic_name, inchikey)
  "
  )
  DBI::dbExecute(
    con,
    "
    CREATE TABLE cichem_views.mv_chemical_identifiers AS
    SELECT * FROM (VALUES
      (1, 'synonym', 'BPA', TRUE),
      (1, 'synonym', 'BPA', TRUE),
      (1, 'synonym', 'Shared', TRUE),
      (1, 'synonym', 'O''Brien', TRUE),
      (1, 'cas_rn', '80-05-7', TRUE),
      (1, 'cas_rn', '137885-53-1', FALSE),
      (1, 'dtxsid', 'DTXSID7020182', TRUE),
      (2, 'cas_rn', '80-05-7', FALSE),
      (2, 'dtxsid', 'DTXSID2', TRUE),
      (2, 'dtxsid', 'DTXSID3', TRUE),
      (2, 'dtxsid', 'DTXSID4', FALSE),
      (2, 'synonym', 'Shared', TRUE),
      (2, 'synonym', 'Second', TRUE),
      (2, 'synonym', 'Retired', FALSE)
    ) AS t(chemical_id, type_name, value, active)
  "
  )
  path
}

test_that('mixed identifiers resolve offline in input order', {
  path <- lookup_fixture(file.path(withr::local_tempdir(), 'test.duckdb'))
  httr2::local_mocked_responses(function(req) stop('Unexpected HTTP request'))
  terms <- c(
    'Bisphenol A',
    ' bpa ',
    '80-05-7',
    'dtxsid7020182',
    'iisb aclafkspit-uhfffaoysa-n',
    'IISBACLAFKSPIT-UHFFFAOYSA-N',
    'cichem000201822',
    '80-05-7',
    "O'Brien",
    "x' OR TRUE --"
  )
  hits <- cipher_lookup(terms, path = path)
  expect_equal(hits$query_index, c(1:4, 6:9))
  expect_identical(hits$query, terms[hits$query_index])
  expect_identical(
    hits$matched_by,
    c(
      'preferred_name',
      'synonym',
      'casrn',
      'dtxsid',
      'inchikey',
      'cichem_id',
      'casrn',
      'synonym'
    )
  )
  expect_true(all(hits$cichem_id == 'CICHEM000201822'))
  expect_true(all(hits$preferred_name == 'Bisphenol A'))
  expect_identical(hits$cas_rns[[1]], '80-05-7')
  expect_identical(hits$dtxsids[[1]], 'DTXSID7020182')
  expect_identical(hits$synonyms[[1]], c('BPA', "O'Brien", 'Shared'))
})

test_that('type selection, ambiguity and retired IDs preserve chemical identity', {
  path <- lookup_fixture(file.path(withr::local_tempdir(), 'test.duckdb'))
  con <- cipher_connect(path = path)
  withr::defer(DBI::dbDisconnect(con))
  shared <- cipher_lookup('Shared', con, type = 'synonym')
  expect_identical(shared$preferred_name, c('Second', 'Bisphenol A'))
  expect_identical(shared$dtxsids[[1]], c('DTXSID2', 'DTXSID3'))
  expect_identical(
    cipher_lookup('Second', con)$matched_by,
    'preferred_name, synonym'
  )
  expect_identical(
    cipher_lookup('Systematic name', con, type = 'name')$matched_by,
    'systematic_name'
  )
  expect_equal(nrow(cipher_lookup('BPA', con, type = 'name')), 0)
  expect_equal(nrow(cipher_lookup('137885-53-1', con)), 0)
  old <- cipher_lookup('80-05-7', con, type = 'casrn', include_inactive = TRUE)
  expect_identical(old$matched_by, c('inactive_casrn', 'casrn'))
  expect_length(old$cas_rns[[1]], 0)
  expect_identical(
    cipher_lookup(
      'DTXSID4',
      con,
      type = 'dtxsid',
      include_inactive = TRUE
    )$matched_by,
    'inactive_dtxsid'
  )
  expect_equal(nrow(cipher_lookup('Retired', con, include_inactive = TRUE)), 0)
  expect_length(cipher_lookup('No identifiers', con)$synonyms[[1]], 0)
  expect_true(DBI::dbIsValid(con))
})

test_that('invalid inputs and unrelated databases fail clearly', {
  for (query in list(character(), c('BPA', NA_character_), '  ', 123)) {
    expect_error(cipher_lookup(query), 'query must')
  }
  expect_error(cipher_lookup('BPA', type = 'other'), 'type must')
  expect_error(cipher_lookup('BPA', include_inactive = NA), 'include_inactive')
  expect_error(cipher_lookup('BPA'), 'exactly one')
  expect_error(cipher_lookup('BPA', con = 1, path = 'foo'), 'exactly one')
  expect_error(cipher_lookup('BPA', con = 1), 'open DuckDB')
  skip_if_not_installed('duckdb')
  con <- DBI::dbConnect(duckdb::duckdb(), config = list(threads = '2'))
  expect_error(cipher_lookup('BPA', con), 'platform/cichem_views')
  DBI::dbDisconnect(con)
  expect_error(cipher_lookup('BPA', con), 'open DuckDB')
})
