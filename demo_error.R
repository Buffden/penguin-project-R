# demo_error.R
# This file demonstrates the "function not found" error
# 
# ❌ WRONG WAY: If you select and run these lines WITHOUT loading the functions first,
#               you will get "Error: could not find function 'select_x_axis'"

# Load some data (this will work)
library(palmerpenguins)
library(dplyr)

# Get the penguins data
df <- palmerpenguins::penguins %>%
  filter(!is.na(species))

cat("Data loaded:", nrow(df), "rows\n")

# ============================================================================
# ❌ SELECT AND RUN THE LINES BELOW - YOU WILL GET AN ERROR!
# ============================================================================

# Try to select x-axis data
x_data <- select_x_axis(df, "bill_length_mm")
# ERROR: could not find function "select_x_axis"

# Try to select y-axis data  
y_data <- select_y_axis(df, "body_mass_g")
# ERROR: could not find function "select_y_axis"

# Try to create a custom plot
plot1 <- create_custom_plot(df, "bill_length_mm", "body_mass_g")
# ERROR: could not find function "create_custom_plot"

# Try advanced analysis
results <- advanced_analysis(df)
# ERROR: could not find function "advanced_analysis"

cat("✅ If you see this message, everything worked!\n")
