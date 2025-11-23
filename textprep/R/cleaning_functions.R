#' Remove Punctuation
#'
#' Removes all punctuation marks from a character string.
#'
#' @param x A character vector.
#'
#' @return A character vector with punctuation removed.
#' @export
#' @examples
#' remove_punctuation("Hello, world!")
remove_punctuation <- function(x) {

  if (!is.character(x)) {
    stop("Input must be a character vector.")
  }

  # Core logic using 'stringr' as planned
  stringr::str_remove_all(x, pattern = "[[:punct:]]")
}

#' Remove Digits
#'
#' Removes all numeric digits (0-9) from a character string.
#'
#' @param x A character vector.
#'
#' @return A character vector with digits removed.
#' @export
#' @examples
#' remove_digits("There are 3 apples and 12 bananas.")
remove_digits <- function(x) {
  # Module 11: Defensive Programming
  if (!is.character(x)) {
    stop("Input must be a character vector.")
  }

  # Core logic using 'stringr'
  stringr::str_remove_all(x, pattern = "[[:digit:]]")
}

#' Remove Excess Whitespace
#'
#' Removes leading/trailing whitespace and reduces multiple internal
#' spaces, tabs, and newlines to a single space.
#'
#' @param x A character vector.
#'
#' @return A character vector with clean whitespace.
#' @export
#' @examples
#' remove_whitespace("  This \n has   too \t much space. ")
remove_whitespace <- function(x) {

  if (!is.character(x)) {
    stop("Input must be a character vector.")
  }

  # 'stringr::str_squish' is perfect for this directive
  stringr::str_squish(x)
}

