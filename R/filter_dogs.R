#' Filter Dog Dataset by Multiple Constraints
#'
#' @param min_weight Numeric, minimum weight in kg. Default is NULL.
#' @param max_weight Numeric, maximum weight in kg. Default is NULL.
#' @param max_age Numeric, maximum age in years. Default is NULL.
#' @param gender Character, either "Male" or "Female". Default is NULL.
#' @param color Character, coat color choice. Default is NULL.
#' @param data A data frame to filter. If NULL, loads the internal package dataset.
#'
#' @return A filtered tibble/data.frame of individual dogs matching the criteria.
#' @export
filter_dogs <- function(min_weight = NULL, max_weight = NULL, max_age = NULL, gender = NULL, color = NULL, data = NULL) {

  # 1. Input Validation using checkmate
  checkmate::assert_number(min_weight, null.ok = TRUE)
  checkmate::assert_number(max_weight, null.ok = TRUE)
  checkmate::assert_number(max_age, null.ok = TRUE)
  checkmate::assert_string(gender, null.ok = TRUE)
  checkmate::assert_string(color, null.ok = TRUE)
  checkmate::assert_data_frame(data, null.ok = TRUE)

  # 2. Simplified Data Loading
  if (is.null(data)) {
    path <- system.file("extdata", "dogs_dataset.csv", package = "dogR")
    data <- readr::read_csv(path, show_col_types = FALSE)
  }

  # 3. Apply filters iteratively using clear base R subsetting
  if (!is.null(min_weight)) data <- data[data$`Weight (kg)` >= min_weight, ]
  if (!is.null(max_weight)) data <- data[data$`Weight (kg)` <= max_weight, ]
  if (!is.null(max_age))    data <- data[data$`Age (Years)` <= max_age, ]
  if (!is.null(gender))     data <- data[tolower(data$Gender) == tolower(gender), ]
  if (!is.null(color))      data <- data[tolower(data$Color) == tolower(color), ]

  # 4. Handle Empty Results Safely
  if (nrow(data) == 0) {
    message("No dogs matched your specific filter criteria.")
    return(NULL)
  }

  return(data)
}
