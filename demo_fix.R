# demo_fix.R
# This file shows the CORRECT way to avoid "function not found" error
#
# ✅ CORRECT WAY: Load the function definitions FIRST, then use them

# ============================================================================
# STEP 1: Load all required packages
# ============================================================================
library(palmerpenguins)
library(dplyr)
library(ggplot2)
library(here)

cat("✓ Packages loaded\n")

# ============================================================================
# STEP 2: Source the function files (LOAD THE FUNCTIONS!)
# ============================================================================
source(here("R", "custom_analysis.R"))  # This loads select_x_axis, etc.

cat("✓ Functions loaded from custom_analysis.R\n")

# ============================================================================
# STEP 3: Load and prepare data
# ============================================================================
df <- palmerpenguins::penguins %>%
  filter(!is.na(species))

cat("✓ Data loaded:", nrow(df), "rows\n")

# ============================================================================
# STEP 4: Now you can use the functions! (SELECT AND RUN THESE)
# ============================================================================

# This will work now!
x_data <- select_x_axis(df, "bill_length_mm")
cat("✓ X-axis data selected:", length(x_data), "values\n")

# This will work now!
y_data <- select_y_axis(df, "body_mass_g")
cat("✓ Y-axis data selected:", length(y_data), "values\n")

# This will work now!
plot1 <- create_custom_plot(df, "bill_length_mm", "body_mass_g")
cat("✓ Custom plot created\n")
print(plot1)

# This will work now!
results <- advanced_analysis(df)
cat("✓ Advanced analysis completed\n")
print(results$summary)

cat("\n========================================\n")
cat("✅ SUCCESS! All functions worked!\n")
cat("========================================\n")
