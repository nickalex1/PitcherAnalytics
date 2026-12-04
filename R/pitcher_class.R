#' Create a pitcher analytics report as a custom S3 object
#' @param data from a Trackman or pitch-tracking dataset
#' @return an object with class pitcher_analytics
#' @export

pitcher_class <- function(data) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

pitcher_name <- unique(data$Pitcher)[1]
pitcher_hand <- if ("PitcherThrows" %in% names(data)) {
  unique(data$PitcherThrows)[1]
}

structure(
  list(
    name = pitcher_name,
    hand = pitcher_hand,
    arsenal = pitch_arsenal(data),
    usage = pitch_usage(data),
    data = data
  ),
  class = "pitcher_analytics"
)
}


#' Print a pitcher analytics summary report as an S3 object
#' @param x a pitcher_analytics object
#' @param ... further arguments necessary
#' @return the original object invisible
#' @export

print.pitcher_analytics <- function(x, ...) {

  cat("Pitcher Analytics Summary\n")
  cat("Pitcher:", x$name, "\n")
  cat("Handedness:", x$hand, "\n")
  cat("Pitch Count:", nrow(x$data), "\n\n")

  cat("Pitch Arsenal:\n")
  print(x$arsenal)

  cat("\nPitch Usage:\n")
  print(x$usage)

  invisible(x)
}
