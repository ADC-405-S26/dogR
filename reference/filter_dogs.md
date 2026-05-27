# Filter Dog Dataset by Multiple Constraints

Filter Dog Dataset by Multiple Constraints

## Usage

``` r
filter_dogs(
  min_weight = NULL,
  max_weight = NULL,
  max_age = NULL,
  gender = NULL,
  color = NULL,
  data = NULL
)
```

## Arguments

- min_weight:

  Numeric, minimum weight in kg. Default is NULL.

- max_weight:

  Numeric, maximum weight in kg. Default is NULL.

- max_age:

  Numeric, maximum age in years. Default is NULL.

- gender:

  Character, either "Male" or "Female". Default is NULL.

- color:

  Character, coat color choice. Default is NULL.

- data:

  A data frame to filter. If NULL, loads the internal package dataset.

## Value

A filtered data.frame of individual dogs matching the criteria.
