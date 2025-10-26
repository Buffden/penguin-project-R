# setup.R - Environment setup script for Cursor R development

# Function to check and install packages
setup_packages <- function() {
  required_packages <- c(
    "languageserver",  # R Language Server Protocol
    "devtools",        # Development tools
    "roxygen2",        # Documentation
    "testthat",        # Testing
    "lintr",          # Code linting
    "styler",         # Code formatting
    "here",           # Path management
    "palmerpenguins", # Data
    "tidymodels",     # ML framework
    "dplyr",          # Data manipulation
    "ggplot2",        # Visualization
    "readr"           # Data I/O
  )
  
  missing_packages <- required_packages[!required_packages %in% installed.packages()[,"Package"]]
  
  if(length(missing_packages) > 0) {
    cat("Installing missing packages:", paste(missing_packages, collapse = ", "), "\n")
    install.packages(missing_packages, repos = "https://cran.r-project.org")
  } else {
    cat("All required packages are already installed!\n")
  }
}

# Function to test the setup
test_setup <- function() {
  cat("Testing R setup for Cursor...\n")
  
  # Test basic functionality
  cat("✓ R version:", R.version.string, "\n")
  
  # Test package loading
  test_packages <- c("languageserver", "here", "palmerpenguins", "tidymodels")
  for(pkg in test_packages) {
    if(require(pkg, character.only = TRUE, quietly = TRUE)) {
      cat("✓ Package", pkg, "loaded successfully\n")
    } else {
      cat("✗ Failed to load package", pkg, "\n")
    }
  }
  
  # Test project structure
  if(file.exists("scripts/main.R")) {
    cat("✓ Project structure looks good\n")
  } else {
    cat("✗ Project structure issue - main.R not found\n")
  }
  
  cat("Setup test complete!\n")
}

# Main setup function
main <- function() {
  cat("=== Cursor R Development Setup ===\n")
  setup_packages()
  test_setup()
  cat("\nSetup complete! You can now use R in Cursor.\n")
  cat("Try running: source('scripts/main.R')\n")
}

# Run setup if this script is executed directly
if(!interactive()) {
  main()
}
