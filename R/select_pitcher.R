#' Can select a single pitcher for a data frame by filtering a dataset to include pitches thrown by only one pitcher
#' @param data from a Trackman or pitch-tracking dataset,
#' @param pitcher who pitched in that dataset
#' @return a filtered data frame of just one selected pitcher
#' @export

select_pitcher <- function(data, pitcher) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!"Pitcher" %in% names(data)) {
    stop("dataset must contain a Pitcher column.")
  }

  pitcher <- trimws(pitcher)

  filtered_data <- data[
    !is.na(data$Pitcher) &
      trimws(as.character(data$Pitcher)) == pitcher,
    ,
    drop = FALSE
  ]

  if (nrow(filtered_data) == 0) {
    stop("No pitches found for this pitcher.")
  }

  return(filtered_data)
}
