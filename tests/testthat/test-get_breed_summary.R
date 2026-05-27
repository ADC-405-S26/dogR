mock_data <- data.frame(
  Breed = c("Airedale Terrier", "Airedale Terrier", "French Bulldog"),
  `Age (Years)` = c(10, 12, 5),
  `Weight (kg)` = c(30, 40, 12),
  Color = c("Tan", "Tan", "Spotted"),
  Gender = c("Male", "Female", "Male"),
  check.names = FALSE # Keeps backticks functioning normally
)

test_that("get_breed_summary returns a list with correct elements", {
  # Run the function on a known breed
  result <- get_breed_summary("Airedale Terrier")

  # Test 1: Is it a list?
  expect_type(result, "list")

  # Test 2: Does it contain the correct name fields?
  expect_named(result, c("breed", "sample_size", "average_age_years", "average_weight_kg", "most_common_color"))

  # Test 3: Does it accurately match the searched breed?
  expect_equal(result$breed, "Airedale Terrier")
})
