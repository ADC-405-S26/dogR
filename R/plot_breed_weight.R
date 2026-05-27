#' Plot Weight Distribution of a Specific Breed
#'
#' @param breed_name Character, name of the breed to plot.
#' @param data A data frame to plot. If NULL, loads the internal package dataset.
#'
#' @return A ggplot object showing the weight distribution count.
#' @export
plot_breed_weight <- function(breed_name, data = NULL) {

  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Package 'ggplot2' is required for this function.", call. = FALSE)}

  if (is.null(data)) {
    path <- system.file("extdata", "dogs_dataset.csv", package = "dogR") #debugging for knitting
    if (path == "") {
      path <- "inst/extdata/dogs_dataset.csv"
    }
    data <- readr::read_csv(path, show_col_types = FALSE)
  }
  breed_sub <- data[tolower(trimws(data$Breed)) == tolower(trimws(breed_name)), ] #filtering based on name
  if (nrow(breed_sub) == 0) {
    stop(paste("Breed '", breed_name, "' not found in the dataset."), call. = FALSE)
  }
  return(
    ggplot2::ggplot(breed_sub, ggplot2::aes(x = breed_sub$`Weight (kg)`)) +
      ggplot2::geom_histogram(bins = 15, fill = "blue", color = "white", alpha = 0.7)+
      ggplot2::labs(
        title = paste("Weight Distribution for:", breed_name),
        x = "Weight (kg)",
        y = "Count (Number of Dogs)"))} #plots
