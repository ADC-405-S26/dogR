mock_plot_data <- data.frame(
  Breed = c("Poodle", "Poodle", "Poodle"),
  `Age (Years)` = c(4, 5, 6),
  `Weight (kg)` = c(18, 20, 22),
  Color = c("White", "Black", "White"),
  Gender = c("Female", "Male", "Female"),
  check.names = FALSE
)
test_that("plot_breed_weight throws an error for breeds not in data", {
  # Test 1: Random breeds crash safely
  expect_error(plot_breed_weight("Golden Retriever", data = mock_plot_data))

  # Test 2: Blanks crash safely
  expect_error(plot_breed_weight("", data = mock_plot_data))

  # Test 3: Numeric inputs crash safely
  expect_error(plot_breed_weight("999", data = mock_plot_data))
})
