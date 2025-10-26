# example_interactive_session.R
# This file shows you how to work interactively with the penguin project
# 
# HOW TO USE:
# 1. Open R terminal: R --no-save
# 2. Run: source('dev_interactive.R')  # This loads everything
# 3. Then select and run chunks below

# ==============================================================================
# INITIALIZATION (Already done by dev_interactive.R)
# ==============================================================================
# When you run dev_interactive.R, these are already loaded:
# - All packages (dplyr, ggplot2, tidymodels, etc.)
# - All functions (load_data, plot_scatter, train_model, etc.)
# - Data (df variable is ready to use)

# ==============================================================================
# CHUNK 1: Explore the data
# ==============================================================================
# Select these lines and run them together (Ctrl/Cmd + Enter)

# View first few rows
head(df)

# Get summary statistics
summary(df)

# Count penguins by species
table(df$species)

# Check dimensions
dim(df)
cat("Rows:", nrow(df), "Columns:", ncol(df), "\n")

# ==============================================================================
# CHUNK 2: Visualization - Scatter Plot
# ==============================================================================
# Select and run these lines

# Create scatter plot
p1 <- plot_scatter(df)

# Display it
print(p1)

# Save it (optional)
# ggsave("my_scatter.png", p1, width = 8, height = 5)

# ==============================================================================
# CHUNK 3: Visualization - Box Plot
# ==============================================================================
# Select and run these lines

# Create box plot
p2 <- plot_box(df)

# Display it
print(p2)

# Save it (optional)
# ggsave("my_boxplot.png", p2, width = 8, height = 5)

# ==============================================================================
# CHUNK 4: Data Analysis
# ==============================================================================
# Select and run these lines

# Average bill length by species
df %>%
  group_by(species) %>%
  summarise(
    avg_bill_length = mean(bill_length_mm, na.rm = TRUE),
    avg_bill_depth = mean(bill_depth_mm, na.rm = TRUE),
    avg_body_mass = mean(body_mass_g, na.rm = TRUE)
  )

# ==============================================================================
# CHUNK 5: Train Machine Learning Model
# ==============================================================================
# Select and run these lines

# Set seed for reproducibility
set.seed(123)

# Train the model
cat("Training model...\n")
fit_obj <- train_model(df)

cat("✓ Model trained successfully!\n")

# ==============================================================================
# CHUNK 6: Evaluate Model Performance
# ==============================================================================
# Select and run these lines

# Get metrics
metrics <- evaluate_model(fit_obj, df)

# Display metrics
print(metrics)

# Get accuracy
accuracy_value <- metrics %>%
  filter(metric == "accuracy") %>%
  pull(value)

cat("Model Accuracy:", round(accuracy_value * 100, 2), "%\n")

# ==============================================================================
# CHUNK 7: Custom Analysis Example
# ==============================================================================
# Select and run these lines

# Filter data for a specific species
adelie_only <- df %>%
  filter(species == "Adelie")

# Create custom plot
ggplot(adelie_only, aes(x = bill_length_mm, y = body_mass_g)) +
  geom_point(color = "steelblue", alpha = 0.6) +
  geom_smooth(method = "lm", color = "red") +
  labs(
    title = "Adelie Penguins: Bill Length vs Body Mass",
    x = "Bill Length (mm)",
    y = "Body Mass (g)"
  ) +
  theme_minimal()

# ==============================================================================
# CHUNK 8: Export Results
# ==============================================================================
# Select and run these lines if you want to save results

# Save metrics
# write.csv(metrics, "my_metrics.csv", row.names = FALSE)

# Save plots
# ggsave("scatter_plot.png", p1, width = 8, height = 5)
# ggsave("box_plot.png", p2, width = 8, height = 5)

# Save processed data
# write.csv(df, "processed_penguins.csv", row.names = FALSE)

cat("\n✓ All examples completed!\n")

# ==============================================================================
# TIPS FOR INTERACTIVE WORK:
# ==============================================================================
# 
# 1. Check what's loaded:      ls()
# 2. Check if function exists:  exists("plot_scatter")
# 3. View help for function:    ?plot_scatter
# 4. Clear environment:         rm(list=ls())
# 5. Reload after editing:      source('R/your_file.R')
# 6. Get current directory:     getwd()
# 7. List files:                list.files()
# 
# ==============================================================================
