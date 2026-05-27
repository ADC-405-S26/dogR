# Create a clear, small mock data frame for filtering tests
mock_filter_data <- data.frame(
  Breed = c("Labrador", "Poodle", "Chihuahua"),
  `Age (Years)` = c(5, 10, 2),
  `Weight (kg)` = c(35, 20, 4),
  Color = c("Black", "White", "Tan"),
  Gender = c("Male", "Female", "Female"),
  check.names = FALSE
)

test_that("filter_dogs handles numeric constraints correctly", {
  # Filter for dogs heavier than 10kg and younger than 8 years (Should only return Labrador)
  result <- filter_dogs(min_weight = 10, max_age = 8, data = mock_filter_data)

  # Test 1: Did it return exactly 1 row?
  expect_equal(nrow(result), 1)

  # Test 2: Is it the correct dog?
  expect_equal(result$Breed, "Labrador")

  # Test 3: Do the values strictly adhere to the filter rules?
  expect_true(all(result$`Weight (kg)` >= 10))
})
