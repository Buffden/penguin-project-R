# Penguin Species Explorer & Classifier

A machine learning project that explores penguin data and builds a classifier to predict penguin species based on physical measurements.

## Project Structure

```
penguin-project/
├─ penguin-project.Rproj    # RStudio project file
├─ R/                       # Function definitions
│  ├─ io.R                  # Data loading and validation
│  ├─ eda.R                 # Exploratory data analysis plots
│  └─ model.R               # Machine learning model functions
├─ scripts/
│  └─ main.R                # Main orchestrator script
├─ output/
│  ├─ plots/                # Generated plots
│  └─ metrics/              # Model performance metrics
└─ renv/                    # R environment management
```

## Features

- **Data Loading**: Uses the built-in `palmerpenguins` dataset
- **Exploratory Data Analysis**: Creates scatter plots and box plots
- **Machine Learning**: K-nearest neighbors classifier for species prediction
- **Reproducible Environment**: Uses `renv` for dependency management

## Usage

1. **Open the project**: Open `penguin-project.Rproj` in RStudio
2. **Restore environment**: Run `renv::restore()` to install dependencies
3. **Run the analysis**: Execute `source("scripts/main.R")`

## Output

The script generates:
- **Plots**: 
  - `scatter_bill.png`: Bill length vs depth by species
  - `box_bodymass.png`: Body mass distribution by species
- **Metrics**: 
  - `metrics.csv`: Model accuracy and confusion matrix

## Model Performance

The K-nearest neighbors classifier achieves:
- **Accuracy**: ~98.5%
- **Confusion Matrix**: Detailed breakdown of predictions vs actual species

## Dependencies

Key packages used:
- `palmerpenguins`: Penguin dataset
- `tidymodels`: Machine learning framework
- `ggplot2`: Data visualization
- `dplyr`: Data manipulation
- `here`: Project path management

## Design Patterns

This project follows several important design patterns:
- **Separation of Concerns**: Each R file has a specific responsibility
- **Modularity**: Functions are organized by purpose (IO, EDA, modeling)
- **Reproducibility**: Environment management with renv
- **Pipeline Architecture**: Clear data flow from loading → exploration → modeling → output
