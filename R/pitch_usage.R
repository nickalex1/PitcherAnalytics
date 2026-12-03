#' Summary of a pitcher's pitch usage mix that calculates the percentage of each pitch thrown
#' @param data from a Trackman or pitch-tracking dataset
#' @return a data frame that shows the pitch count and percentage of each pitch thrown
#' @export

pitch_usage <- function(data) {

  data |>
    dplyr::group_by(AutoPitchType) |>
    dplyr::summarise(
      Pitches = dplyr::n(),
      .groups = "drop"
    ) |>
    dplyr::mutate(
      Usage = round(Pitches / sum(Pitches) * 100, 1)
    ) |>
    dplyr::arrange(dplyr::desc(Pitches))
}
