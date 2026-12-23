article_fixtures <- function() {
  jsonlite::read_json(test_path('fixtures', 'articles.json'))
}

metadata_response <- function(article) {
  httr2::response(
    headers = list('content-type' = 'application/json'),
    body = charToRaw(jsonlite::toJSON(article, auto_unbox = TRUE, digits = NA))
  )
}

test_that('metadata alone lists all ten platform and six source databases', {
  articles <- article_fixtures()
  urls <- character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    metadata_response(articles[[basename(req$url)]])
  })
  all <- cipher_databases()
  expect_setequal(
    urls,
    paste0('https://api.figshare.com/v2/articles/', names(articles))
  )
  expect_length(urls, 7)
  expect_equal(nrow(all), 16)
  expect_equal(sum(endsWith(all$filename, '.duckdb.zip')), 10)
  expect_equal(sum(endsWith(all$filename, '.duckdb')), 6)
  expect_equal(all$bytes[all$dataset == 'source/ciexpo_media'], 5364789248)
  expect_equal(all$file_id[all$dataset == 'platform/ciexpo_media'], 72658984)
  expect_setequal(
    cipher_databases('source')$dataset,
    c(
      'source/ciexpo_use',
      'source/ciexpo_emission',
      'source/ciexpo_intake',
      'source/ciexpo_media',
      'source/citox_profiling',
      'source/citk'
    )
  )
})

test_that('source history lists published versions with their own file and citation', {
  url <- 'https://api.figshare.com/v2/articles/34439610/versions'
  current <- article_fixtures()[['34439610']]
  current$doi <- '10.60752/102376.34439610.v2'
  current$published_date <- '2026-12-18T22:54:23Z'
  old <- current
  old$version <- 1
  old$doi <- '10.60752/102376.34439610.v1'
  old$published_date <- '2026-10-14T15:00:21Z'
  old$files[[2]]$name <- 'ciexpo_media_v0.duckdb'
  old$files[[2]]$id <- 70035651
  old$files[[2]]$download_url <- 'https://ndownloader.figshare.com/files/70035651'
  httr2::local_mocked_responses(function(req) {
    if (req$url == url) return(metadata_response(list(
      list(version = 1, url = paste0(url, '/1')),
      list(version = 2, url = paste0(url, '/2'))
    )))
    if (req$url == paste0(url, '/1')) return(metadata_response(old))
    if (req$url == paste0(url, '/2')) return(metadata_response(current))
    stop('Unexpected request: ', req$url)
  })

  versions <- cipher_versions('source/ciexpo_media')
  expect_equal(versions$version, c(2, 1))
  expect_identical(versions$latest, c(TRUE, FALSE))
  expect_identical(versions$doi, c(current$doi, old$doi))
  expect_identical(versions$published_date, c(current$published_date, old$published_date))
  expect_identical(versions$filename, c('ciexpo_media_V1.duckdb', 'ciexpo_media_v0.duckdb'))
  expect_equal(versions$file_id, c(72794935, 70035651))
  expect_equal(versions$bytes[1], 5364789248)
  expect_identical(versions$article_url, paste0(url, c('/2', '/1')))
})

test_that('platform history only includes releases containing the selected snapshot', {
  url <- 'https://api.figshare.com/v2/articles/35297437/versions'
  old <- article_fixtures()[['35297437']]
  current <- old
  current$version <- 3
  current$files <- current$files[-2]
  httr2::local_mocked_responses(function(req) {
    if (req$url == url) return(metadata_response(list(list(version = 3), list(version = 1))))
    if (req$url == paste0(url, '/3')) return(metadata_response(current))
    if (req$url == paste0(url, '/1')) return(metadata_response(old))
    stop('Unexpected request: ', req$url)
  })

  versions <- cipher_versions('platform/ciexpo_emission')
  expect_identical(versions$dataset, 'platform/ciexpo_emission')
  expect_equal(versions$version, 1)
  expect_false(versions$latest)
  expect_identical(versions$doi, NA_character_)
  expect_identical(versions$published_date, NA_character_)
  expect_error(cipher_versions('platform/unknown'), 'Missing')
  old$files <- c(old$files, old$files[2])
  expect_error(cipher_versions('platform/ciexpo_emission'), 'ambiguous')
})

test_that('versions without a DuckDB file are skipped while bad responses fail', {
  current <- article_fixtures()[['34439610']]
  old <- current
  old$version <- 1
  old$files <- old$files[1]
  index <- list(list(version = 1), list(version = 2))
  httr2::local_mocked_responses(function(req) {
    metadata_response(switch(basename(req$url),
      versions = index, '1' = old, '2' = current,
      stop('Unexpected request: ', req$url)
    ))
  })
  expect_equal(cipher_versions('source/ciexpo_media')$version, 2)
  old$version <- 3
  expect_error(cipher_versions('source/ciexpo_media'), 'Unexpected article')
  index <- list(list(version = 1), list(version = 1))
  expect_error(cipher_versions('source/ciexpo_media'), 'duplicate')
  index <- list(list(version = -1))
  expect_error(cipher_versions('source/ciexpo_media'), 'Invalid')
})

test_that('version history requires one exact dataset key', {
  httr2::local_mocked_responses(function(req) stop('Unexpected network request'))
  for (key in c('source', 'platform', 'source/unknown', 'platform/')) {
    expect_error(cipher_versions(key), 'one dataset')
  }
  expect_error(cipher_versions(NULL), 'one nonempty')
  expect_error(cipher_versions(c('source/citk', 'source/ciexpo_media')), 'one nonempty')
})

test_that('quarterly checks select the newest local snapshot per dataset', {
  root <- withr::local_tempdir()
  article <- article_fixtures()[['35297437']]
  article$files[[2]]$name <- 'ciri-dp_ciexpo_emission_2026q4_r10.duckdb.zip'
  urls <- character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    metadata_response(article)
  })
  release <- file.path(root, 'cipher-35297437-v1-123')
  dir.create(release)
  file.create(file.path(release, 'ciri-dp_ciexpo_emission_2026q4_r9.duckdb'))
  file.create(file.path(root, c(
    'ciri-dp_ciexpo_emission_2026q4_r2.duckdb',
    'ciri-dp_ciexpo_media_2025q4_r99.duckdb',
    'ciri-dp_ciexpo_use_2027q1_r1.duckdb',
    'ciri-dp_cichem_views_2026q4_r1.duckdb',
    'ciri-dp_dp_2026q4_r1.duckdb.zip',
    'ciri-dp_dp_2026q4_r1.duckdb.part'
  )))
  result <- cipher_check_updates(dest_dir = root)
  expect_identical(urls, 'https://api.figshare.com/v2/articles/35297437')
  expect_equal(nrow(result), 10L)
  row <- function(key) result[result$dataset == paste0('platform/', key), ]
  expect_identical(row('ciexpo_emission')$baseline, '2026q4_r9')
  expect_identical(row('ciexpo_emission')$status, 'new_revision')
  expect_identical(row('ciexpo_media')$status, 'new_quarter')
  expect_identical(row('ciexpo_use')$status, 'ahead')
  expect_identical(row('cichem_views')$status, 'current')
  expect_identical(row('dp')$status, 'not_downloaded')
  expect_setequal(result$dataset[result$update_available],
                  c('platform/ciexpo_emission', 'platform/ciexpo_media'))
  file.create(file.path(root, 'ciri-dp_ciexpo_emission_2026q4_r10.duckdb'))
  one <- cipher_check_updates('platform/ciexpo_emission', root)
  expect_identical(one$status, 'current')
  expect_identical(one$baseline, '2026q4_r10')
})

test_that('pinned comparisons distinguish new snapshots from article edits', {
  old <- article_fixtures()[['35297437']]
  latest <- old
  latest$version <- 2L
  old$files <- old$files[-length(old$files)]
  latest$files[[2]]$name <- 'ciri-dp_ciexpo_emission_2027q1_r1.duckdb.zip'
  url <- 'https://api.figshare.com/v2/articles/35297437'
  urls <- character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    metadata_response(if (req$url == url) latest else old)
  })
  changes <- cipher_check_updates(version = 1)
  expect_identical(urls, c(url, paste0(url, '/versions/1')))
  expect_equal(sum(changes$status == 'current'), 8L)
  expect_setequal(changes$status[changes$update_available],
                  c('new_dataset', 'new_quarter'))
  expect_true(all(changes$version == 2L))
  expect_identical(changes$latest[changes$status == 'new_quarter'], '2027q1_r1')
  expect_identical(cipher_check_updates('platform/dp', version = 1)$status,
                   'new_dataset')
  urls <- character()
  expect_false(any(cipher_check_updates(version = 2)$update_available))
  expect_identical(urls, url)
  expect_error(cipher_check_updates(version = 3), 'exceeds')
  empty <- cipher_check_updates(dest_dir = withr::local_tempdir())
  expect_true(all(empty$status == 'not_downloaded'))
  expect_false(any(empty$update_available))
})

test_that('invalid update requests fail before contacting Figshare', {
  httr2::local_mocked_responses(function(req) stop('Unexpected network request'))
  expect_error(cipher_check_updates('source/citk'), 'platform')
  expect_error(cipher_check_updates(dest_dir = tempfile()), 'does not exist')
  expect_error(cipher_check_updates(version = 1.5), 'positive integer')
  expect_error(cipher_check_updates(dest_dir = '.', version = 1), 'either')
})

test_that('version pins query only the selected article and check the response', {
  article <- article_fixtures()[['34439610']]
  urls <- character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    metadata_response(article)
  })
  row <- cipher_databases('source/ciexpo_media', version = 2)
  expect_identical(
    urls,
    'https://api.figshare.com/v2/articles/34439610/versions/2'
  )
  expect_identical(row$article_url, urls)
  expect_identical(row$filename, 'ciexpo_media_V1.duckdb')
  expect_error(cipher_databases('source/ciexpo_media', 1), 'Unexpected article')
  article$files[[2]]$computed_md5 <- NULL
  expect_identical(cipher_databases('source/ciexpo_media')$md5, row$md5)
  article$files[[2]]$name <- '../outside.duckdb'
  expect_error(cipher_databases('source/ciexpo_media'), 'Invalid file metadata')
})

test_that('selection and version mistakes cannot trigger bulk downloads', {
  httr2::local_mocked_responses(function(req) {
    stop('Unexpected network request')
  })
  expect_error(cipher_download('source', tempdir()), 'one dataset')
  expect_error(cipher_download('platform', tempdir()), 'one dataset')
  expect_error(cipher_download('source/citk', ''), 'dest_dir')
  expect_error(cipher_databases('unknown'), 'Unknown dataset')
  expect_error(cipher_databases(c('platform', 'source')), 'one nonempty')
  expect_error(cipher_databases(version = 1), 'single article')
  for (version in list(0, -1, NA, 1.5, Inf, '1', 1:2)) {
    expect_error(cipher_databases('platform', version), 'positive integer')
  }
})

test_that('missing and ambiguous platform keys fail before transfer', {
  article <- article_fixtures()[['35297437']]
  httr2::local_mocked_responses(function(req) metadata_response(article))
  expect_error(cipher_databases('platform/absent'), 'Missing or ambiguous')
  article$files <- c(article$files, article$files[2])
  expect_error(
    cipher_databases('platform/ciexpo_emission'),
    'Missing or ambiguous'
  )
})

# A synthetic header exercises file handling without distributing a database.
fixture_bytes <- c(raw(8), charToRaw('DUCK example'))
fixture_db <- 'ciri-dp_ciexpo_emission_2026q4_r1.duckdb'

make_archive <- function(root, checksum = NULL, extra = NULL) {
  db <- file.path(root, fixture_db)
  writeBin(fixture_bytes, db)
  files <- db
  if (!is.null(checksum)) {
    writeLines(checksum, paste0(db, '.sha256'))
    files <- c(db, paste0(db, '.sha256'))
  }
  if (!is.null(extra)) {
    writeLines('unwanted', file.path(root, extra))
    files <- c(files, file.path(root, extra))
  }
  archive <- tempfile(tmpdir = root, fileext = '.zip')
  zip::zipr(archive, files)
  archive
}

tiny_article <- function(file, platform = TRUE) {
  id <- if (platform) '35297437' else '35054437'
  article <- article_fixtures()[[id]]
  entry <- article$files[[if (platform) 2 else 1]]
  entry$size <- file.size(file)
  entry$computed_md5 <- digest::digest(file = file, algo = 'md5')
  entry$supplied_md5 <- NULL
  article$files <- list(entry)
  article
}

test_that('a verified ZIP yields one reusable database and preserves edited files', {
  root <- withr::local_tempdir()
  sha <- digest::digest(fixture_bytes, algo = 'sha256', serialize = FALSE)
  archive <- make_archive(root, paste(sha, fixture_db, sep = '  '))
  dest <- file.path(root, 'new destination')
  article <- tiny_article(archive)
  httr2::local_mocked_responses(function(req) metadata_response(article))
  downloads <- 0L
  local_mocked_bindings(fetch_file = function(url, path) {
    expect_identical(url, 'https://ndownloader.figshare.com/files/72658963')
    downloads <<- downloads + 1L
    file.copy(archive, path)
  })
  get_path <- function() cipher_download('platform/ciexpo_emission', dest, 1)
  path <- get_path()
  expect_identical(cipher_check_updates('platform/ciexpo_emission', dest)$status,
                   'current')
  expect_identical(basename(path), fixture_db)
  expect_identical(readBin(path, 'raw', 100), fixture_bytes)
  expect_length(list.files(dest, pattern = '[.]zip$', recursive = TRUE), 0)
  expect_identical(get_path(), path)
  writeLines('changed', path)
  expect_error(get_path(), 'Cannot verify')
  expect_identical(readLines(path), 'changed')
  expect_identical(downloads, 1L)
})

test_that('standalone files use the selected version and work without remote MD5', {
  root <- withr::local_tempdir()
  file <- file.path(root, 'test.db')
  writeBin(fixture_bytes, file)
  article <- tiny_article(file, platform = FALSE)
  httr2::local_mocked_responses(function(req) metadata_response(article))
  local_mocked_bindings(fetch_file = function(url, path) {
    expect_identical(url, 'https://ndownloader.figshare.com/files/71793751')
    file.copy(file, path)
  })
  first <- cipher_download('source/citk', root, 1)
  expect_identical(readBin(first, 'raw', 100), fixture_bytes)
  article$version <- 2
  article$files[[1]]$computed_md5 <- NULL
  second <- cipher_download('source/citk', root, 2)
  expect_false(identical(first, second))
  expect_true(all(file.exists(first, second)))
  expect_identical(cipher_download('source/citk', root, 2), second)
})

test_that('failed transfers and invalid files leave no partial downloads', {
  root <- withr::local_tempdir()
  dest <- file.path(root, 'target')
  archive <- make_archive(root, paste(strrep('0', 64), fixture_db))
  article <- tiny_article(archive)
  httr2::local_mocked_responses(function(req) metadata_response(article))
  interrupted <- TRUE
  local_mocked_bindings(fetch_file = function(url, path) {
    file.copy(archive, path)
    if (interrupted) stop('interrupted')
  })
  fails <- function(msg) {
    expect_error(cipher_download('platform/ciexpo_emission', dest), msg)
    expect_length(list.files(dest, all.files = TRUE, no.. = TRUE), 0)
  }
  fails('interrupted')
  interrupted <- FALSE
  fails('SHA-256 mismatch')
  article$files[[1]]$computed_md5 <- strrep('0', 32)
  fails('MD5 mismatch')
  article$files[[1]]$size <- 1
  fails('size mismatch')
  archive <- make_archive(root, 'bad checksum')
  article <- tiny_article(archive)
  fails('Invalid SHA-256')
  archive <- make_archive(root, extra = 'another.duckdb')
  article <- tiny_article(archive)
  fails('unsafe ZIP')
  writeLines('HTML error page', archive)
  article <- tiny_article(archive, platform = FALSE)
  expect_error(cipher_download('source/citk', dest), 'DuckDB signature')
  expect_length(list.files(dest, all.files = TRUE, no.. = TRUE), 0)
})
