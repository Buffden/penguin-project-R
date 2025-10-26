# 🔴 Error Reproduction & Fix Guide

## 🎯 Purpose
This guide helps you reproduce the exact "function not found" error you experienced in your industrial application, then shows you how to fix it.

---

## 📁 Files Created for This Demo

1. **`R/custom_analysis.R`** - Contains functions (like your industrial app's functions)
   - `select_x_axis()`
   - `select_y_axis()`
   - `create_custom_plot()`
   - `calculate_correlation()`
   - `advanced_analysis()`

2. **`demo_error.R`** - Code that will FAIL (reproduces your error)

3. **`demo_fix.R`** - Code that works correctly (shows the solution)

---

## 🔴 PART 1: Reproduce the Error

### Step 1: Start a Fresh R Session
```bash
cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
R --no-save
```

### Step 2: Try to Run Code WITHOUT Loading Functions
Open `demo_error.R` in Cursor and follow these instructions:

**Select ONLY these lines and run them:**
```r
library(palmerpenguins)
library(dplyr)

df <- palmerpenguins::penguins %>%
  filter(!is.na(species))
```

**This will work fine.** ✅

### Step 3: Now Try to Use a Function
**Select this line and run it:**
```r
x_data <- select_x_axis(df, "bill_length_mm")
```

**🔴 YOU WILL GET THIS ERROR:**
```
Error: could not find function "select_x_axis"
```

### Step 4: Try Other Functions - Same Error!
**Select and run these lines one by one:**
```r
y_data <- select_y_axis(df, "body_mass_g")
# Error: could not find function "select_y_axis"

plot1 <- create_custom_plot(df, "bill_length_mm", "body_mass_g")
# Error: could not find function "create_custom_plot"

results <- advanced_analysis(df)
# Error: could not find function "advanced_analysis"
```

**🔴 ALL WILL FAIL with "function not found" error!**

---

## 💡 Why Does This Happen?

**The Problem:**
- The functions (`select_x_axis`, etc.) are DEFINED in `R/custom_analysis.R`
- But you never told R to LOAD that file
- R doesn't automatically know about functions in other files
- So when you try to use them, R says "I don't know what that is!"

**Think of it like this:**
- `R/custom_analysis.R` = A toolbox in your garage
- Your code = You trying to use a hammer
- Problem: You never brought the toolbox into the room!

---

## ✅ PART 2: Fix the Error

### Solution 1: Load the Functions First

**Step 1: Start Fresh**
```r
# Clear everything
rm(list = ls())
```

**Step 2: Load the Function File FIRST**
```r
# Load packages
library(palmerpenguins)
library(dplyr)
library(ggplot2)
library(here)

# ⭐ THIS IS THE KEY STEP - Load the functions!
source(here("R", "custom_analysis.R"))
```

**Step 3: Now Use the Functions**
```r
# Load data
df <- palmerpenguins::penguins %>%
  filter(!is.na(species))

# Now these will work! ✅
x_data <- select_x_axis(df, "bill_length_mm")
y_data <- select_y_axis(df, "body_mass_g")
plot1 <- create_custom_plot(df, "bill_length_mm", "body_mass_g")
results <- advanced_analysis(df)
```

**✅ IT WORKS!**

---

## 🎬 Step-by-Step Exercise

### Exercise 1: Reproduce the Error

1. **Open Terminal and Start R:**
   ```bash
   cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
   R --no-save
   ```

2. **In R, run these commands:**
   ```r
   library(palmerpenguins)
   df <- palmerpenguins::penguins
   ```

3. **Now try to use the function (this will FAIL):**
   ```r
   x_data <- select_x_axis(df, "bill_length_mm")
   ```

4. **Observe the error:**
   ```
   Error: could not find function "select_x_axis"
   ```

### Exercise 2: Fix the Error

1. **Now load the functions:**
   ```r
   source('R/custom_analysis.R')
   ```

2. **Try again (this will WORK):**
   ```r
   x_data <- select_x_axis(df, "bill_length_mm")
   ```

3. **You should see:**
   ```
   Selecting axis: bill_length_mm
   ```

**✅ SUCCESS!**

---

## 🔍 Visual Comparison

### ❌ WRONG: Without Loading Functions
```
┌─────────────────────────────────┐
│ R Environment (Memory)          │
├─────────────────────────────────┤
│ ✓ df (data)                     │
│ ✓ palmerpenguins (package)      │
│                                 │
│ ❌ select_x_axis? NOT HERE!     │
│ ❌ create_custom_plot? NOT HERE!│
└─────────────────────────────────┘

Result: Error: function not found
```

### ✅ CORRECT: After Loading Functions
```
┌─────────────────────────────────┐
│ R Environment (Memory)          │
├─────────────────────────────────┤
│ ✓ df (data)                     │
│ ✓ palmerpenguins (package)      │
│ ✓ select_x_axis (function)      │
│ ✓ select_y_axis (function)      │
│ ✓ create_custom_plot (function) │
│ ✓ advanced_analysis (function)  │
└─────────────────────────────────┘

Result: Everything works! ✅
```

---

## 🎯 Practice Scripts

### Run the Error Demo:
```bash
R --no-save
```
```r
# Load only the data
library(palmerpenguins)
df <- penguins

# Try to use function (will FAIL)
select_x_axis(df, "bill_length_mm")
# Error: could not find function "select_x_axis"
```

### Run the Fix Demo:
```bash
R --vanilla -e "source('demo_fix.R')"
```

This will show you the CORRECT way - everything will work!

---

## 📊 Test Your Understanding

### Question 1: What's missing here?
```r
library(dplyr)
df <- read.csv("data.csv")
result <- my_custom_function(df)  # ❌ Error!
```

**Answer:** You forgot to `source()` the file containing `my_custom_function()`

### Question 2: Fix this code:
```r
library(ggplot2)
data <- load_data()
plot <- create_custom_plot(data)  # ❌ Error!
```

**Answer:**
```r
library(ggplot2)
source('R/plotting_functions.R')  # ✅ Load functions first!
data <- load_data()
plot <- create_custom_plot(data)  # ✅ Now it works!
```

---

## 🎓 Key Lessons

1. **Functions don't magically appear** - You must load them with `source()`
2. **Load functions BEFORE using them** - Order matters!
3. **Check what's loaded** - Use `ls()` to see available functions
4. **Create an init script** - Load all functions at the start
5. **This applies to ALL R projects** - Including your industrial application

---

## 🚀 Apply to Your Industrial Application

In your industrial project, you should:

1. **Create an init file:**
   ```r
   # init_project.R
   source("R/data_processing.R")
   source("R/visualization.R")
   source("R/analysis.R")
   # ... all your function files
   ```

2. **Always run init first:**
   ```r
   source('init_project.R')
   # Now all functions are available
   ```

3. **Then use your functions:**
   ```r
   result <- select_x_axis(data)  # ✅ Works!
   ```

---

## ✅ Summary

**The Error:** "could not find function 'select_x_axis'"

**The Cause:** You tried to use a function before loading the file that defines it

**The Fix:** Always `source()` function files before using them

**The Pattern:**
```r
# 1. Load packages
library(your_packages)

# 2. Load functions (THIS IS KEY!)
source('R/your_functions.R')

# 3. Now use the functions
result <- your_function()  # ✅ Works!
```

---

Now try it yourself! Follow the exercises above to experience the error and fix it. 🎯
