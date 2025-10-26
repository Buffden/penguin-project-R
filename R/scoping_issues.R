# R/scoping_issues.R
# This file demonstrates variable scoping issues similar to your industrial application
# 
# THE PROBLEM: A variable passed as an argument to a parent function
#              causes "object not found" errors in child functions

# ==============================================================================
# SCENARIO 1: The Problem - Variable Scoping in dplyr/tidyverse
# ==============================================================================

# This is similar to your report_4_3_8_3_refProjects function
filter_and_summarize <- function(df, select_x_axis, select_y_axis) {
  
  # This will FAIL because dplyr uses non-standard evaluation (NSE)
  # select_x_axis is a CHARACTER STRING, not a column name
  result <- df %>%
    group_by(species) %>%
    summarise(
      avg_value = mean(select_x_axis, na.rm = TRUE)  # ❌ ERROR!
      # Error: object 'select_x_axis' not found
    )
  
  return(result)
}

# ==============================================================================
# SCENARIO 2: Another Common Problem - Using Variables in select()
# ==============================================================================

select_columns_wrong <- function(df, column_name) {
  # This will FAIL
  result <- df %>%
    select(species, column_name)  # ❌ Looks for a column literally named "column_name"
  
  return(result)
}

# ==============================================================================
# SCENARIO 3: Using Variables in filter()
# ==============================================================================

filter_by_value_wrong <- function(df, column_name, threshold) {
  # This will FAIL
  result <- df %>%
    filter(column_name > threshold)  # ❌ Error: object 'column_name' not found
  
  return(result)
}

# ==============================================================================
# SCENARIO 4: gather() with variable column names
# ==============================================================================

gather_columns_wrong <- function(df, select_x_axis) {
  # This is similar to your code:
  # gather(select_x_axis, duration, c(engiduration, engiprogress, ...))
  
  result <- df %>%
    gather(select_x_axis, value, bill_length_mm, bill_depth_mm)
    # ❌ Creates a column literally named "select_x_axis" instead of using the variable
  
  return(result)
}

# ==============================================================================
# SOLUTIONS: How to Fix Variable Scoping Issues
# ==============================================================================

# SOLUTION 1: Use !!sym() or .data[[]] for column references
filter_and_summarize_FIXED <- function(df, select_x_axis, select_y_axis) {
  
  # Method 1: Using .data[[]]
  result <- df %>%
    group_by(species) %>%
    summarise(
      avg_value = mean(.data[[select_x_axis]], na.rm = TRUE)  # ✅ WORKS!
    )
  
  return(result)
}

# SOLUTION 2: Use all_of() or any_of() for select()
select_columns_FIXED <- function(df, column_name) {
  
  result <- df %>%
    select(species, all_of(column_name))  # ✅ WORKS!
  
  return(result)
}

# SOLUTION 3: Use .data[[]] for filter()
filter_by_value_FIXED <- function(df, column_name, threshold) {
  
  result <- df %>%
    filter(.data[[column_name]] > threshold)  # ✅ WORKS!
  
  return(result)
}

# SOLUTION 4: Use key = !!sym() for gather()
gather_columns_FIXED <- function(df, select_x_axis) {
  library(rlang)
  
  result <- df %>%
    gather(key = !!sym(select_x_axis), value, bill_length_mm, bill_depth_mm)
    # ✅ WORKS! Uses the VALUE of select_x_axis as the column name
  
  return(result)
}

# ==============================================================================
# YOUR EXACT SCENARIO: Nested Functions with Variable Passing
# ==============================================================================

# Parent function (like your report_4_3_8_3_range)
analyze_penguins_WRONG <- function(df, select_x_axis, select_y_axis) {
  
  # Call child function
  result <- child_function_WRONG(df, select_x_axis, select_y_axis)
  
  return(result)
}

child_function_WRONG <- function(df, select_x_axis, select_y_axis) {
  
  # This will FAIL
  result <- df %>%
    group_by(species) %>%
    summarise(
      mean_x = mean(select_x_axis, na.rm = TRUE),  # ❌ ERROR!
      mean_y = mean(select_y_axis, na.rm = TRUE)   # ❌ ERROR!
    )
  
  return(result)
}

# FIXED VERSION
analyze_penguins_FIXED <- function(df, select_x_axis, select_y_axis) {
  
  result <- child_function_FIXED(df, select_x_axis, select_y_axis)
  
  return(result)
}

child_function_FIXED <- function(df, select_x_axis, select_y_axis) {
  
  # ✅ WORKS! Use .data[[]]
  result <- df %>%
    group_by(species) %>%
    summarise(
      mean_x = mean(.data[[select_x_axis]], na.rm = TRUE),
      mean_y = mean(.data[[select_y_axis]], na.rm = TRUE)
    )
  
  return(result)
}

# ==============================================================================
# ADVANCED: Your Exact Pattern - gather() with variable key
# ==============================================================================

# This mimics your code structure
process_data_WRONG <- function(df, select_x_axis) {
  
  result <- df %>%
    gather(key, value, c(bill_length_mm, bill_depth_mm, body_mass_g)) %>%
    spread(key, value) %>%
    gather(select_x_axis, duration, c(bill_length_mm, bill_depth_mm))
    # ❌ Creates literal column "select_x_axis" not the value
  
  return(result)
}

process_data_FIXED <- function(df, select_x_axis) {
  library(rlang)
  
  result <- df %>%
    gather(key, value, c(bill_length_mm, bill_depth_mm, body_mass_g)) %>%
    spread(key, value) %>%
    gather(!!sym(select_x_axis), duration, c(bill_length_mm, bill_depth_mm))
    # ✅ WORKS! Uses !!sym() to inject the variable
  
  return(result)
}

# ==============================================================================
# REAL WORLD EXAMPLE: Complete workflow like yours
# ==============================================================================

# Main function (like report_4_3_8_3_range)
penguin_analysis_complete <- function(df, select_x_axis, select_y_axis, 
                                      select_species = "Adelie") {
  
  # Process data
  df_processed <- process_penguin_data(df, select_x_axis, select_y_axis)
  
  # Calculate statistics
  df_stats <- calculate_statistics(df_processed, select_x_axis, select_y_axis)
  
  # Filter by species
  df_filtered <- filter_species(df_stats, select_species)
  
  return(df_filtered)
}

# Helper function 1
process_penguin_data <- function(df, select_x_axis, select_y_axis) {
  
  result <- df %>%
    select(species, island, all_of(c(select_x_axis, select_y_axis))) %>%
    filter(!is.na(.data[[select_x_axis]]) & !is.na(.data[[select_y_axis]]))
  
  return(result)
}

# Helper function 2
calculate_statistics <- function(df, select_x_axis, select_y_axis) {
  
  result <- df %>%
    group_by(species) %>%
    summarise(
      mean_x = mean(.data[[select_x_axis]], na.rm = TRUE),
      mean_y = mean(.data[[select_y_axis]], na.rm = TRUE),
      sd_x = sd(.data[[select_x_axis]], na.rm = TRUE),
      sd_y = sd(.data[[select_y_axis]], na.rm = TRUE),
      n = n()
    ) %>%
    ungroup()
  
  return(result)
}

# Helper function 3
filter_species <- function(df, species_name) {
  
  result <- df %>%
    filter(species == species_name)
  
  return(result)
}

# ==============================================================================
# HELPER FUNCTION: Demonstrate the difference
# ==============================================================================

show_scoping_issue <- function() {
  library(palmerpenguins)
  library(dplyr)
  
  df <- penguins %>% filter(!is.na(species))
  
  cat("\n❌ WRONG WAY (will fail):\n")
  cat("Trying: analyze_penguins_WRONG(df, 'bill_length_mm', 'bill_depth_mm')\n")
  
  tryCatch({
    analyze_penguins_WRONG(df, 'bill_length_mm', 'bill_depth_mm')
  }, error = function(e) {
    cat("ERROR:", e$message, "\n")
  })
  
  cat("\n✅ CORRECT WAY (will work):\n")
  cat("Trying: analyze_penguins_FIXED(df, 'bill_length_mm', 'bill_depth_mm')\n")
  
  result <- analyze_penguins_FIXED(df, 'bill_length_mm', 'bill_depth_mm')
  print(result)
}
