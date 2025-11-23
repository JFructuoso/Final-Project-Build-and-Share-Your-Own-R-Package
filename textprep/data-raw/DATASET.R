
#creates the sample dataset for the package.


survey_responses <- data.frame(
  id = c(1, 2, 3, 4),
  response = c(
    "I loved it! (10/10)",
    "  It was... okay. ",
    "My number is 555-1234.",
    "This\nis on\tmultiple lines."
  )
)

#saves the data in the 'data/' folder
usethis::use_data(survey_responses, overwrite = TRUE)

