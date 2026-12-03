#' A 2d visualization of release points color coded by pitch type using release side and release height values.
#' @param data from rea Trackman or pitch-tracking dataset
#' @return ggplot visualization showing pitch release points
#' @export

release_point_plot <- function(data) {

  pitcher_hand <- unique(stats::na.omit(data$PitcherThrows))

  if (pitcher_hand == "Right") {
    x_limits <- c(0, 3)
  } else {
    x_limits <- c(-3, 0)
  }

  ggplot2::ggplot(data, ggplot2::aes(
    x = as.numeric(RelSide),
    y = as.numeric(RelHeight),
    color = AutoPitchType
  )) +
    ggplot2::geom_point(size = 3) +
    ggplot2::scale_x_continuous(
      limits = x_limits,
      breaks = seq(x_limits[1], x_limits[2], by = 0.5)
    ) +
    ggplot2::scale_y_continuous(
      limits = c(3.5, 6.5),
      breaks = seq(3.5, 6.5, by = 0.5)
    ) +
    ggplot2::labs(
      title = "Pitch Release Point",
      x = "Release Side (feet)",
      y = "Release Height (feet)",
      color = "Pitch Type"
    ) +
    ggplot2::theme_minimal()
}
