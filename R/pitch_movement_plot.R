#' Visualization of pitch movements on a plot based on horizontal break and induced vertical break.
#' Color codes the pitch shapes based on pitch type
#' @param data from a Trackman or pitch-tracking dataset
#' @return ggplot visualization showing pitch movements
#' @export

pitch_movement_plot <- function(data) {

  ggplot2::ggplot(data, ggplot2::aes(
    x = as.numeric(HorzBreak),
    y = as.numeric(InducedVertBreak),
    color = AutoPitchType
  )) +
    ggplot2::geom_point(size = 3) +
    ggplot2::geom_hline(yintercept = 0, color = "black", linewidth = 0.8) +
    ggplot2::geom_vline(xintercept = 0, color = "black", linewidth = 0.8) +
    ggplot2::scale_x_continuous(
      limits = c(-25, 25),
      breaks = seq(-25, 25, by = 5)
    ) +
    ggplot2::scale_y_continuous(
      limits = c(-25, 25),
      breaks = seq(-25, 25, by = 5)
    ) +
    ggplot2::labs(
      title = "Pitch Movement Profile",
      x = "Horizontal Break (inches)",
      y = "Induced Vertical Break (inches)",
      color = "Pitch Type"
    ) +
    ggplot2::theme_minimal()
}
