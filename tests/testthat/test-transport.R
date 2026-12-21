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
