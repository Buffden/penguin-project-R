# scripts/main.R
library(here)
source(here("R", "io.R"))
source(here("R", "eda.R"))
source(here("R", "model.R"))

df <- load_data()
df <- validate_data(df)

# EDA
p1 <- plot_scatter(df)     # bill length vs depth by species
p2 <- plot_box(df)         # body mass by species

dir.create(here("output", "plots"), showWarnings = FALSE, recursive = TRUE)
ggplot2::ggsave(here("output", "plots", "scatter_bill.png"), p1, width = 8, height = 5)
ggplot2::ggsave(here("output", "plots", "box_bodymass.png"), p2, width = 8, height = 5)

# Model
set.seed(123)
fit_obj <- train_model(df)
metrics <- evaluate_model(fit_obj, df)

dir.create(here("output", "metrics"), showWarnings = FALSE, recursive = TRUE)
readr::write_csv(metrics, here("output", "metrics", "metrics.csv"))

message("Done. Plots and metrics saved.")
