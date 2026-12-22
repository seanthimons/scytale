test_that('dry runs encode path segments and omit optional projections', {
  withr::local_options(list(scytale.dry_run = NULL))
  scytale_dry_run(TRUE)
  req <- get_chemical_search_equal('name / space+?', 'standard')
  expect_s3_class(req, 'httr2_request')
  expect_identical(
    req$url,
    paste0(
      'https://api.chemicalinsights.ul.org/chemical/search/equal/',
      'name%20%2F%20space%2B%3F?projection=standard'
    )
  )
  req <- get_exposure_media_sample_summary_by_cichem_id('CICHEM000201822')
  expect_true(endsWith(req$url, '/by-cichem-id/CICHEM000201822'))
  req <- post_chemical_collection_chemicals_integrate(
    list(collections = list(list(856L)))
  )
  expect_identical(req$method, 'POST')
  expect_identical(req$body$data$collections, list(list(856L)))
})

test_that('CIPHER decodes JSON records and returns image bytes intact', {
  withr::local_options(list(scytale.dry_run = FALSE))
  png <- as.raw(c(137, 80, 78, 71, 13, 10, 26, 10))
  httr2::local_mocked_responses(function(req) {
    if (endsWith(req$url, '?type=png')) {
      httr2::response(headers = list('content-type' = 'image/png'), body = png)
    } else {
      httr2::response(
        headers = list('content-type' = 'application/json'),
        body = charToRaw('{"data":[{"cichemId":"CICHEM000201822"}]}')
      )
    }
  })
  hits <- get_chemical_search_equal('80-05-7', 'standard')
  id <- hits$data[[1]]$cichemId
  expect_identical(id, 'CICHEM000201822')
  expect_identical(get_chemical_image_by_cichem_id(id, 'png'), png)
  expect_error(get_chemical_search_equal('80-05-7', 'invalid'))
})

test_that('the connection check reports CIPHER health and HTTP status', {
  withr::local_options(list(scytale.dry_run = FALSE, scytale.request = NULL))
  code <- 200L
  body <- '{"status":"UP"}'
  httr2::local_mocked_responses(function(req) {
    expect_identical(req$method, 'GET')
    expect_identical(req$url, 'https://api.chemicalinsights.ul.org/actuator/health')
    expect_equal(req$options$timeout_ms, 5000)
    httr2::response(
      status_code = code,
      headers = list('content-type' = 'application/vnd.spring-boot.actuator.v3+json'),
      body = charToRaw(body)
    )
  })

  expect_identical(cipher_check_connection(), data.frame(
    ok = TRUE, http_status = 200L, status = 'UP', message = NA_character_
  ))

  code <- 503L
  body <- '{"status":"DOWN"}'
  expect_identical(cipher_check_connection(), data.frame(
    ok = FALSE, http_status = 503L, status = 'DOWN',
    message = 'Health endpoint returned HTTP 503'
  ))

  code <- 200L
  body <- '<html>Proxy sign-in page</html>'
  expect_identical(cipher_check_connection(), data.frame(
    ok = FALSE, http_status = 200L, status = NA_character_,
    message = 'Response did not include a valid health status'
  ))
})

test_that('the connection check uses the API base URL and honors dry run', {
  withr::local_options(list(
    scytale.dry_run = TRUE,
    scytale.request = list(base_url = 'https://example.test/cipher')
  ))
  httr2::local_mocked_responses(function(req) stop('unexpected network request'))

  request <- cipher_check_connection()
  expect_s3_class(request, 'httr2_request')
  expect_identical(request$url, 'https://example.test/cipher/actuator/health')

  scytale_dry_run(FALSE)
  httr2::local_mocked_responses(function(req) {
    stop(errorCondition('Connection failed', class = 'httr2_failure'))
  })
  result <- cipher_check_connection()
  expect_false(result$ok)
  expect_identical(result$http_status, NA_integer_)
  expect_match(result$message, 'connection, TLS, or timeout failure', fixed = TRUE)
})
