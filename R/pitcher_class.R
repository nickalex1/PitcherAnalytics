#' Create a pitcher analytics report as a custom S3 object
#' @param data from a Trackman or pitch-tracking dataset
#' @return an object with class pitcher_analytics
#' @export

pitcher_class <- function(data) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  structure(
    data,
    class = c("pitcher_analytics", class(data))
  )
}

#' Print a pitcher analytics report as an S3 object
#' @param x a pitcher_analytics object
#' @param ... further arguments necessary
#' @return the original object invisible
#' @export

print.pitcher_analytics <- function(x, ...) {

  cat("Pitcher Analytics Object\n")
  cat("Number of pitches:", nrow(x), "\n")
  cat("Number of pitch types:", length(unique(x$AutoPitchType)), "\n")

  invisible(x)
}
