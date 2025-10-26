# 🎯 Interactive R Development in Cursor

## The Problem: "Function Not Found" Error

When you select code and run it, R executes **only that code**. If your code calls a function defined elsewhere, R won't find it unless you've loaded it first.

### ❌ **What Causes the Error:**
```r
# You select and run this line:
result <- select_x_axis(data)  # ERROR: select_x_axis not found!

# Why? Because you didn't load the file containing select_x_axis()
```

### ✅ **The Solution:**
You must **source** (load) the files containing your functions BEFORE using them.

---

## 🚀 **Recommended Workflow for Interactive Development**

### **Method 1: Use the Interactive Setup Script (BEST)**

1. **Start R Console:**
   ```bash
   cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
   R --no-save
   ```

2. **Load everything at once:**
   ```r
   source('dev_interactive.R')
   ```

3. **Now select and run any code chunks you want!**
   ```r
   # These will work because functions are already loaded:
   p1 <- plot_scatter(df)
   print(p1)
   
   summary(df)
   head(df)
   ```

---

### **Method 2: Manual Step-by-Step (Industrial Practice)**

This is how you'd work in a real production environment:

```r
# ==============================================================================
# INITIALIZATION BLOCK - Run this FIRST (select all and run together)
# ==============================================================================

# 1. Set working directory
setwd("/Users/harshwardhanpatil/Work/R Projects/penguin-project")

# 2. Load libraries
library(here)
library(dplyr)
library(ggplot2)
library(tidymodels)
library(readr)

# 3. Source all function files
source(here("R", "io.R"))
source(here("R", "eda.R"))
source(here("R", "model.R"))

# 4. Load data
df <- load_data()
df <- validate_data(df)

# ==============================================================================
# Now you can run individual chunks below
# ==============================================================================

# Chunk 1: Explore data
head(df)
summary(df)
table(df$species)

# Chunk 2: Create plots
p1 <- plot_scatter(df)
print(p1)

p2 <- plot_box(df)
print(p2)

# Chunk 3: Train model
set.seed(123)
fit_obj <- train_model(df)

# Chunk 4: Evaluate model
metrics <- evaluate_model(fit_obj, df)
print(metrics)
```

---

### **Method 3: Cursor's Send to Terminal (Quick Testing)**

1. **Open R Terminal:**
   - Press `Ctrl/Cmd + `` (backtick)
   - Type: `R --no-save`

2. **Send initialization code:**
   ```r
   source('dev_interactive.R')
   ```

3. **Select code and send to terminal:**
   - Select the code you want to run
   - Right-click → "Run in Active Terminal"
   - Or use keyboard shortcut (varies by OS)

---

## 📋 **Best Practices for Industrial Applications**

### **1. Always Have an Init Script**
Create a file like `init_session.R` or `dev_interactive.R` that loads everything:

```r
# init_session.R
source("config/config.R")      # Configuration
source("R/utils.R")            # Utility functions
source("R/data_processing.R")  # Data functions
source("R/models.R")           # Model functions
source("R/visualization.R")    # Plotting functions

# Load common data
data <- load_data()
cat("Session initialized!\n")
```

### **2. Use Explicit Dependencies**
At the top of each R file, document what it depends on:

```r
# R/visualization.R
# Dependencies: ggplot2, dplyr
# Requires: df (data frame with columns: x, y, group)

plot_custom <- function(df) {
  # Your code
}
```

### **3. Check Function Availability**
Add defensive checks:

```r
if (!exists("select_x_axis")) {
  stop("Function select_x_axis not found. Did you source the required files?")
}
```

### **4. Use a Startup File**
Create `.Rprofile` in your project root:

```r
# .Rprofile
if (interactive()) {
  cat("Loading project environment...\n")
  source("dev_interactive.R")
}
```

---

## 🎯 **Quick Reference Commands**

### **Start Interactive Session:**
```bash
cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
R --no-save
```

### **Inside R - Load Everything:**
```r
source('dev_interactive.R')
```

### **Test a Single Function:**
```r
# Load only what you need
source('R/io.R')
df <- load_data()
head(df)
```

### **Reload After Making Changes:**
```r
# If you edit a function file, reload it:
source('R/model.R')  # Reloads updated functions
```

---

## 🔍 **Debugging "Function Not Found" Errors**

### **Check What Functions Are Available:**
```r
# List all functions in current environment
ls()

# Check if specific function exists
exists("select_x_axis")

# See where it's defined
find("select_x_axis")
```

### **Find Which File Contains a Function:**
```bash
# In terminal (not R)
grep -r "select_x_axis <-" R/
grep -r "select_x_axis = function" R/
```

### **Load and Test Incrementally:**
```r
# Load files one at a time to find issues
source('R/file1.R')
cat("File 1 loaded\n")

source('R/file2.R')
cat("File 2 loaded\n")

# Test function
my_function()
```

---

## 💡 **Pro Tips**

1. **Always run initialization code first** before running individual chunks
2. **Keep your init script updated** when you add new functions
3. **Use `ls()` frequently** to see what's loaded in your environment
4. **Reload files after editing** them: `source('R/your_file.R')`
5. **Clear environment if needed**: `rm(list=ls())` then reload everything

---

## 🎬 **Example: Full Workflow**

```r
# ============================================
# STEP 1: Initialize (RUN THIS FIRST!)
# ============================================
source('dev_interactive.R')

# ============================================
# STEP 2: Now run any code chunks you want
# ============================================

# Explore data
summary(df)
table(df$species)

# Test visualization
p1 <- plot_scatter(df)
print(p1)

# Quick model test
fit_obj <- train_model(df)
metrics <- evaluate_model(fit_obj, df)
print(metrics)

# ============================================
# STEP 3: Save results if needed
# ============================================
ggsave("test_plot.png", p1, width = 8, height = 6)
write.csv(metrics, "test_metrics.csv")
```

---

## 🚨 **Common Mistakes to Avoid**

1. ❌ Running code chunks without sourcing function files first
2. ❌ Forgetting to reload files after editing them
3. ❌ Not checking if functions exist before calling them
4. ❌ Working in wrong directory (use `getwd()` to check)
5. ❌ Not clearing environment when testing (old objects linger)

---

## ✅ **Your Action Plan**

1. Open R console: `R --no-save`
2. Run: `source('dev_interactive.R')`
3. Select and run individual code chunks
4. Reload files when you make changes
5. Use `ls()` to verify functions are loaded
