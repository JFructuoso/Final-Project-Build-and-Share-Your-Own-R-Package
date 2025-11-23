library(testthat)

# Test the output of the cleaning functions
test_that("Functions remove elements correctly", {
  expect_equal(remove_punctuation("a.b,c!"), "abc")
  expect_equal(remove_digits("v1.0.9"), "v..")
  expect_equal(remove_whitespace("  a \n b  "), "a b")
})

# Test the 'str_squish' logic specifically
test_that("remove_whitespace handles all types of space", {
  expect_equal(remove_whitespace(" leading"), "leading")
  expect_equal(remove_whitespace("trailing "), "trailing")
  expect_equal(remove_whitespace("new\nline"), "new line")
  expect_equal(remove_whitespace("tab\tstop"), "tab stop")
})

# Test the Defensive Programming
test_that("Functions error on non-character input", {
  expect_error(remove_punctuation(123), "Input must be a character vector.")
  expect_error(remove_digits(FALSE), "Input must be a character vector.")
  expect_error(remove_whitespace(factor("a")), "Input must be a character vector.")
})
