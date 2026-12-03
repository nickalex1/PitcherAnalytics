#' A 3d visualization of release point color coded by average pitch type using release side, release height, and extension.
#' @param data from a Trackman or pitch-tracking dataset
#' @return an interactive Plotly visualization showing release point
#' @export

release_point_3d <- function(data) {

  avg_data <- data |>
    dplyr::group_by(AutoPitchType) |>
    dplyr::summarise(
      RelSide = mean(as.numeric(RelSide), na.rm = TRUE),
      RelHeight = mean(as.numeric(RelHeight), na.rm = TRUE),
      Extension = mean(as.numeric(Extension), na.rm = TRUE),
      .groups = "drop"
    ) |>
    dplyr::filter(
      is.finite(RelSide),
      is.finite(RelHeight),
      is.finite(Extension)
    )

  plotly::plot_ly(
    data = avg_data,
    x = ~Extension,
    y = ~RelSide,
    z = ~RelHeight,
    color = ~AutoPitchType,
    type = "scatter3d",
    mode = "markers",
    marker = list(size = 7, symbol = "diamond")
  ) |>
    plotly::layout(
      title = "Average 3D Release Point by Pitch Type",
      scene = list(
        xaxis = list(
          title = "Extension (feet)",
          range = c(7, 4)
        ),
        yaxis = list(
          title = "Release Side (feet)",
          range = c(-3, 3)
        ),
        zaxis = list(
          title = "Release Height (feet)",
          range = c(3.5, 6.5)
        ),
        camera = list(
          eye = list(x = 1.5, y = 1.5, z = 1.2)
        )
      )
    )
}
