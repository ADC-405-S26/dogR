#' Plot Weight Distribution of a Specific Breed
#'
#' @param breed_name Character, name of the breed to plot.
#' @param data A data frame to plot. If NULL, loads the internal package dataset.
#'
#' @return A ggplot object showing the weight distribution count.
#' @export
plot_breed_weight <- function(breed_name, data = NULL) {
  if (is.null(data)) {
    path <- system.file("extdata", "dogs_dataset.csv", package = "dogR") #debugging for knitting
    if (path == "") {path <- "inst/extdata/dogs_dataset.csv"}

    data <- readr::read_csv(path, show_col_types = FALSE)
  }
  breed_sub <- data[data$Breed == breed_name, ]
  if (nrow(breed_sub) == 0) {
    stop(paste("Breed '", breed_name, "' not found in the dataset."), call. = FALSE)
  }
  return(
    ggplot2::ggplot(breed_sub, ggplot2::aes(x =get("Weight (kg)"))) +
      ggplot2::geom_histogram(bins = 15, fill = "blue", color = "white", alpha = 0.7)+
      ggplot2::labs(
        title = paste("Weight Distribution for:", breed_name),
        x = "Weight(kg)",
        y = "Number of Dogs"))} #plots
