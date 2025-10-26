# R/model.R
train_model <- function(df) {
  pkgs <- c("tidymodels", "dplyr")
  invisible(lapply(pkgs, require, character.only = TRUE))

  df_mod <- df %>%
    dplyr::select(species, bill_length_mm, bill_depth_mm, flipper_length_mm, body_mass_g, island, sex) %>%
    dplyr::filter(dplyr::if_all(dplyr::everything(), ~ !is.na(.)))

  set.seed(123)
  split <- initial_split(df_mod, prop = 0.8, strata = species)
  train <- training(split)
  test  <- testing(split)

  recipe <- recipe(species ~ ., data = train) %>%
    step_dummy(all_nominal_predictors()) %>%
    step_zv(all_predictors()) %>%
    step_normalize(all_numeric_predictors())

  model <- nearest_neighbor(neighbors = 7) %>%  # simple, robust
    set_engine("kknn") %>%
    set_mode("classification")

  wf <- workflow(recipe, model) %>% fit(train)

  list(workflow = wf, test = test)
}

evaluate_model <- function(fit_obj, df) {
  pkgs <- c("tidymodels", "dplyr", "yardstick")
  invisible(lapply(pkgs, require, character.only = TRUE))

  wf   <- fit_obj$workflow
  test <- fit_obj$test

  preds <- predict(wf, new_data = test, type = "class") %>%
    dplyr::bind_cols(test %>% dplyr::select(species))

  acc  <- yardstick::accuracy(preds, truth = species, estimate = .pred_class)
  cm   <- yardstick::conf_mat(preds, truth = species, estimate = .pred_class)

  # Flatten confusion matrix to a tiny table for CSV
  cm_tbl <- as.data.frame(cm$table)
  metrics <- dplyr::bind_rows(
    dplyr::tibble(metric = "accuracy", value = acc$.estimate),
    dplyr::tibble(metric = paste0("cm_", cm_tbl$Prediction, "_", cm_tbl$Truth), value = cm_tbl$Freq)
  )
  metrics
}
