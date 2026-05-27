mock_filter_data <- data.frame(
  Breed = c("Labrador", "Poodle", "Chihuahua"),
  `Age (Years)` = c(5, 10, 2),
  `Weight (kg)` = c(35, 20, 4),
  Color = c("Black", "White", "Tan"),
  Gender = c("Male", "Female", "Female"),
  check.names = FALSE
)

test_that("filter_dogs handles numeric constraints correctly", {
  # Filter for dogs heavier than 10kg and younger than 8 years
  result <- filter_dogs(min_weight = 10, max_age = 8, data = mock_filter_data)

  # does it return a row
  expect_equal(nrow(result), 1)

  # check for correct breed/dog
  expect_equal(result$Breed, "Labrador")

  # does it follow the filter looking at weights
  expect_true(all(result$`Weight (kg)` >= 10))
})
