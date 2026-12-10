test_that("CountryPopulation returns error for non-existent country", {
  expect_error(CountryPopulation("NonExistentCountry"))
})

test_that("CountryPopulation works for valid country", {
  expect_silent(CountryPopulation("China"))
})
