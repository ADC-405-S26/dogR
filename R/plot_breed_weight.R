#' Plot Weight Distribution of a Specific Breed
#'
#' @param breed_name Character, name of the breed to plot.
#' @param data A data frame to plot. If NULL, loads the internal package dataset.
#'
#' @return A ggplot object showing the weight distribution count.
#' @export
plot_breed_weight <- function(breed_name, data = NULL) {

  # 1. Check if ggplot2 is installed
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Package 'ggplot2' is required for this function.", call. = FALSE)
  }

  # 2. Input Validation using checkmate
  checkmate::assert_string(breed_name, min.chars = 1)
  checkmate::assert_data_frame(data, null.ok = TRUE)

  # 3. Simplified Data Loading (Using your exact package name template)
  if (is.null(data)) {
    path <- system.file("extdata", "dogs_dataset.csv", package = "toypackageMT")
    data <- readr::read_csv(path, show_col_types = FALSE)
  }

  # 4. Clean base R filtering (keeps R CMD check happy)
  breed_sub <- data[tolower(trimws(data$Breed)) == tolower(trimws(breed_name)), ]

  if (nrow(breed_sub) == 0) {
    stop(paste("Breed '", breed_name, "' not found in the dataset."), call. = FALSE)
  }

  mean_w <- mean(breed_sub[["Weight (kg)"]], na.rm = TRUE)

  # 5. Build and return the plot cleanly
  return(
    ggplot2::ggplot(breed_sub, ggplot2::aes(x = ggplot2::.data[["Weight (kg)"]])) +
      ggplot2::geom_histogram(bins = 15, fill = "skyblue", color = "white", alpha = 0.7) +
      ggplot2::geom_freqpoly(bins = 15, color = "darkblue", linewidth = 1) +
      ggplot2::geom_vline(xintercept = mean_w, color = "red", linetype = "dashed", linewidth = 1) +
      ggplot2::labs(
        title = paste("Weight Distribution for:", breed_name),
        subtitle = paste("Red line indicates average weight (", round(mean_w, 1), "kg)"),
        x = "Weight (kg)",
        y = "Count (Number of Dogs)"
      ) +
      ggplot2::theme_minimal()
  )
}
