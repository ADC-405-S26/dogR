# Introduction to dogR

The `dogR` package provides functions for getting useful information on
some dogs. To install this package from GitHub, use

``` r

# install.packages("remotes")
# install.packages("devtools")
devtools::install_github("ADC-405-S26/dogR")
```

Load the package using the following code.

``` r

library(dogR)
```

The package contains three functions

- `get_breed_summary`
- `filter_dogs`
- `plot_breed_weight`

The data set is taken from Kaggle.
(<https://www.kaggle.com/datasets/waqi786/dogs-dataset-3000-records>)
