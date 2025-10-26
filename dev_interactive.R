# dev_interactive.R
# Interactive Development Workflow
# Run this FIRST to load all functions into your R session

# ==============================================================================
# STEP 1: Load all required packages
# ==============================================================================
cat("Loading packages...\n")
library(here)
library(palmerpenguins)
library(dplyr)
library(ggplot2)
library(tidymodels)
library(readr)

# ==============================================================================
# STEP 2: Source all function files (load function definitions)
# ==============================================================================
cat("Loading function definitions...\n")
source(here("R", "io.R"))
source(here("R", "eda.R"))
source(here("R", "model.R"))

# ==============================================================================
# STEP 3: Verify functions are loaded
# ==============================================================================
cat("\n✓ Available functions:\n")
cat("  - load_data()\n")
cat("  - validate_data(df)\n")
cat("  - plot_scatter(df)\n")
cat("  - plot_box(df)\n")
cat("  - train_model(df)\n")
cat("  - evaluate_model(fit_obj, df)\n")

# ==============================================================================
# STEP 4: Load and prepare data
# ==============================================================================
cat("\nLoading data...\n")
df <- load_data()
df <- validate_data(df)
cat("✓ Data loaded:", nrow(df), "rows\n")

# ==============================================================================
# EXAMPLE: Now you can run code chunks interactively
# ==============================================================================

# Example 1: Test plotting
# Select and run these lines:
# p1 <- plot_scatter(df)
# print(p1)

# Example 2: Test modeling
# Select and run these lines:
# set.seed(123)
# fit_obj <- train_model(df)
# metrics <- evaluate_model(fit_obj, df)
# print(metrics)

# Example 3: Explore data
# Select and run these lines:
# summary(df)
# table(df$species)
# head(df)

cat("\n========================================\n")
cat("✓ Interactive session ready!\n")
cat("You can now select and run code chunks.\n")
cat("========================================\n")
