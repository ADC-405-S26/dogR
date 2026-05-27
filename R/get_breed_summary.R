#' Get Summary Statistics for a Dog Breed
#'
#' Computes basic demographic metrics such as average age, average weight,
#' total sample size, and color for a dog breed.
#'
#' @param breed_name Character, the name of the breed to summarize.
#' @param data A data frame containing dog metrics.
#'
#' @return A list containing structured summary statistics for the target breed.
#' @export

get_breed_summary <- function(breed_name, data = NULL) {

  checkmate::assert_string(breed_name, min.chars = 1) #checks validation
  checkmate::assert_data_frame(data, null.ok = TRUE)

  if (is.null(data)) {
    path <- system.file("extdata", "dogs_dataset.csv", package = "dogR") #loads the information
    data <- readr::read_csv(path, show_col_types = FALSE)
  }

  breed_sub <- data[tolower(trimws(data$Breed)) == tolower(trimws(breed_name)), ] #filters the breed
  if (nrow(breed_sub) == 0) {
    stop(paste("Breed '", breed_name, "' not found in the dataset."), call. = FALSE) #if breed isn't found
  }

  return (list(breed = breed_name,
    sample_size = nrow(breed_sub),
    average_age_years = round(mean(breed_sub$`Age (Years)`, na.rm = TRUE), 1),
    average_weight_kg = round(mean(breed_sub$`Weight (kg)`, na.rm = TRUE), 1),
    most_common_color = names(which.max(table(breed_sub$Color))) #returns the data clean
  ))
}
