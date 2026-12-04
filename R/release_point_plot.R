#' A 2d visualization of release points color coded by pitch type using release side and release height values.
#' @param data from a Trackman or pitch-tracking dataset
#' @return ggplot visualization showing pitch release points
#' @export

release_point_plot <- function(data) {

  ggplot2::ggplot(data, ggplot2::aes(
    x = RelSide,
    y = RelHeight,
    color = AutoPitchType
  )) +
    ggplot2::geom_point(size = 3) +
    ggplot2::geom_vline(
      xintercept = 0,
      color = "black",
      linewidth = .6
    ) +
    ggplot2::facet_wrap(
      ~PitcherThrows,
      scales = "free_x"
    ) +
    ggplot2::coord_cartesian(
      xlim = c(-4, 4),
      ylim = c(3.5, 7)
    ) +
    ggplot2::labs(
      title = "Pitch Release Point by Pitcher Handedness",
      x = "Release Side (feet)",
      y = "Release Height (feet)",
      color = "Pitch Type"
    ) +
    ggplot2::theme_minimal()
}
