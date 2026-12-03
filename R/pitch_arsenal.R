#' Summary of a Pitcher's arsenal, or the pitches he features along with their pitch shape and velocity.
#' Includes pitch count, avg Velocity, max Velocity, avg HB, and avg IVB by pitch type
#' @param data from a Trackman or pitch-tracking dataset
#' @return data frame that summarizes a pitcher's pitch shapes
#' @export

pitch_arsenal <- function(data) {

  data |>
    dplyr::group_by(AutoPitchType) |>
    dplyr::summarise(
      Pitches = dplyr::n(),
      Avg_Velo = mean(as.numeric(RelSpeed), na.rm = TRUE),
      Max_Velo = max(as.numeric(RelSpeed), na.rm = TRUE),
      Avg_IVB = mean(as.numeric(InducedVertBreak), na.rm = TRUE),
      Avg_HB = mean(as.numeric(HorzBreak), na.rm = TRUE),
      .groups = "drop"
    ) |>
    dplyr::arrange(dplyr::desc(Pitches))
}
