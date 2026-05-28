
<!-- README.md is generated from README.Rmd. Please edit that file -->

# dogR

<!-- badges: start -->

<!-- badges: end -->

The goal of `dogR` is to explore a dog dataset using functions to learn
some fun characteristics and predictive modeling.

## Installation

You can install the development version of dogR from
[GitHub](https://github.com/) with:

``` r
# install.packages("devtools")
devtools::install_github("ADC-405-S26/dogR")
```

## Warning

When loading into another project, ensure that all other packages are
cleared or updated when running.

## Example

Below are basic examples which shows you how to use the package’s
functions:

Load the library

``` r
library(dogR)
```

Using get_breed_summary(x), you can get a quick summary of a specific
dog breed.

``` r
get_breed_summary("Airedale Terrier")
#> $breed
#> [1] "Airedale Terrier"
#> 
#> $sample_size
#> [1] 55
#> 
#> $average_age_years
#> [1] 8.2
#> 
#> $average_weight_kg
#> [1] 31.8
#> 
#> $most_common_color
#> [1] "Tricolor"
```

filter_dogs() takes in multiple filtering variables and returns an
updated table.

``` r
small_young_dogs <- filter_dogs(
  max_weight = 10, 
  max_age = 3, 
  gender = "Female"
)
head(small_young_dogs)
#> # A tibble: 6 × 5
#>   Breed                `Age (Years)` `Weight (kg)` Color    Gender
#>   <chr>                        <dbl>         <dbl> <chr>    <chr> 
#> 1 Chinese Shar-Pei                 1            10 Cream    Female
#> 2 Chihuahua                        3             5 Red      Female
#> 3 Weimaraner                       2            10 Merle    Female
#> 4 Bernese Mountain Dog             1             8 Tricolor Female
#> 5 Basenji                          2             8 Bicolor  Female
#> 6 Pekingese                        2            10 Spotted  Female
```

plot_breed_weight(““) returns a weight distribution count for a specific
breed

``` r
plot_breed_weight("Poodle")
```

<img src="man/figures/README-plot-1.png" alt="" width="100%" />
