# R/io.R
load_data <- function() {
  pkgs <- c("palmerpenguins", "dplyr", "ggplot2", "readr", "here")
  invisible(lapply(pkgs, require, character.only = TRUE))
  palmerpenguins::penguins
}

validate_data <- function(df) {
  stopifnot(all(c("species","bill_length_mm","bill_depth_mm","flipper_length_mm","body_mass_g","island","sex") %in% names(df)))
  df %>% dplyr::filter(!is.na(species)) %>% dplyr::filter(dplyr::if_all(dplyr::everything(), ~ TRUE))
}
