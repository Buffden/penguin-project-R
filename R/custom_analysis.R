# R/custom_analysis.R
# This file contains custom analysis functions that will be used later

select_x_axis <- function(df, axis_name) {
  cat("Selecting axis:", axis_name, "\n")
  
  available_axes <- c("bill_length_mm", "bill_depth_mm", 
                      "flipper_length_mm", "body_mass_g")
  
  if (!axis_name %in% available_axes) {
    stop("Invalid axis name. Choose from: ", paste(available_axes, collapse = ", "))
  }
  
  df[[axis_name]]
}

select_y_axis <- function(df, axis_name) {
  cat("Selecting axis:", axis_name, "\n")
  
  available_axes <- c("bill_length_mm", "bill_depth_mm", 
                      "flipper_length_mm", "body_mass_g")
  
  if (!axis_name %in% available_axes) {
    stop("Invalid axis name. Choose from: ", paste(available_axes, collapse = ", "))
  }
  
  df[[axis_name]]
}

create_custom_plot <- function(df, x_var, y_var, color_by = "species") {
  library(ggplot2)
  
  ggplot(df, aes_string(x = x_var, y = y_var, color = color_by)) +
    geom_point(size = 3, alpha = 0.7) +
    geom_smooth(method = "lm", se = TRUE) +
    labs(
      title = paste(y_var, "vs", x_var),
      x = x_var,
      y = y_var
    ) +
    theme_minimal() +
    theme(
      plot.title = element_text(hjust = 0.5, size = 14, face = "bold"),
      legend.position = "bottom"
    )
}

calculate_correlation <- function(df, var1, var2) {
  x <- df[[var1]]
  y <- df[[var2]]
  
  # Remove NA values
  valid_indices <- complete.cases(x, y)
  x <- x[valid_indices]
  y <- y[valid_indices]
  
  corr <- cor(x, y)
  
  cat("Correlation between", var1, "and", var2, ":", round(corr, 3), "\n")
  
  return(corr)
}

advanced_analysis <- function(df) {
  cat("\n=== Advanced Penguin Analysis ===\n")
  
  # Calculate correlations
  corr1 <- calculate_correlation(df, "bill_length_mm", "bill_depth_mm")
  corr2 <- calculate_correlation(df, "flipper_length_mm", "body_mass_g")
  
  # Summary by species
  library(dplyr)
  summary_stats <- df %>%
    group_by(species) %>%
    summarise(
      n = n(),
      avg_bill_length = mean(bill_length_mm, na.rm = TRUE),
      avg_body_mass = mean(body_mass_g, na.rm = TRUE)
    )
  
  return(list(
    correlations = c(bill_depth = corr1, body_mass = corr2),
    summary = summary_stats
  ))
}
