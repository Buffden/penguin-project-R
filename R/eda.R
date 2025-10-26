# R/eda.R
plot_scatter <- function(df) {
  ggplot2::ggplot(df, ggplot2::aes(bill_length_mm, bill_depth_mm, color = species)) +
    ggplot2::geom_point(na.rm = TRUE) +
    ggplot2::labs(title = "Bill length vs depth", x = "Bill length (mm)", y = "Bill depth (mm)")
}

plot_box <- function(df) {
  ggplot2::ggplot(df, ggplot2::aes(species, body_mass_g, fill = species)) +
    ggplot2::geom_boxplot(na.rm = TRUE, outlier.alpha = 0.2) +
    ggplot2::labs(title = "Body mass by species", x = NULL, y = "Body mass (g)") +
    ggplot2::theme(legend.position = "none")
}
