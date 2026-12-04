## code to prepare `DATASET` dataset goes here

library(readr)

sample_game <- read_csv(
  "data/20261016-SteinbrennerField-2_unverified.csv",
  col_types = cols(.default = col_character())
)

#Edit: convert the numbers only once here so the dataset is easier to use.
#Will no longer call for as.numeric() on multiple functions
sample_game <- readr::type_convert(sample_game)


usethis::use_data(sample_game, overwrite = TRUE)
