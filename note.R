install.packages(c("available", "pak")) #downloads to check available package names
install.packages(c("devtools", "checkmate", "tidyverse", "remotes","readr")) #packages

pak::pkg_name_check("dogR")
usethis::create_package("/cloud/project")
usethis::use_build_ignore("note.R")
library(devtools)
getwd() # should see /cloud/project

usethis::use_directory("inst/extdata") # folder for csv file

##loads all the R script files for functions
usethis::use_r("get_breed_summary")
devtools::load_all()

usethis::use_r("filter_dogs")
devtools::load_all()

usethis::use_r("plot_breed_weight")
devtools::load_all()

##loads the packages needed
usethis::use_package("readr")
usethis::use_package("ggplot2")
usethis::use_package("checkmate")
devtools::check()

##includes the license
usethis:: use_mit_license()
devtools::check()

devtools::document()  # this needs to be run every time we update the documentation
devtools::load_all()
devtools::check()

##creates the test files
usethis::use_testthat()

usethis::use_test("get_breed_summary")
devtools::load_all()
devtools::test()

usethis::use_test("filter_dogs")
devtools::load_all()
devtools::test()

usethis::use_test("plot_breed_weight")
devtools::load_all()
devtools::test()

devtools::document()
devtools::load_all()
devtools::check()

##creates the readme
usethis::use_readme_rmd
devtools::build_readme()
devtools::check()

##creates the vignettes
usethis::use_vignette(name = "intro-to-dogR", title = "Introduction to dogR")
devtools::build_vignettes()  # to convert the RMd into website readable html
devtools::check()

##creates the website
usethis::use_pkgdown()  # run this only once
pkgdown::build_site()   # run this everytime there is an update to anything inside your package
usethis::use_pkgdown_github_pages()  # notice the changes, run this only once
devtools::check()
