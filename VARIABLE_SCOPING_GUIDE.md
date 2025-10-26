# 🔍 Variable Scoping Issues in R (Your Exact Problem!)

## 🎯 Your Problem

You pass `select_x_axis` as a function argument, but inside the function when you use it with dplyr/tidyverse operations, you get:

```
Error: object 'select_x_axis' not found
```

**Even though you passed it as an argument!**

---

## 🧠 Why This Happens

### The Issue: Non-Standard Evaluation (NSE)

R's tidyverse (dplyr, tidyr, ggplot2) uses **Non-Standard Evaluation (NSE)**:

```r
# Normal R evaluation
mean(df$bill_length_mm)  # ✅ Works

# NSE - dplyr looks for column names, not variables
df %>% summarise(avg = mean(bill_length_mm))  # ✅ Works

# But with a variable...
column_name <- "bill_length_mm"
df %>% summarise(avg = mean(column_name))  # ❌ FAILS!
# dplyr looks for a column literally named "column_name"
```

---

## 🔴 Your Exact Scenario Reproduced

### Your Code Pattern:

```r
report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  df <- df_ibm %>%
    gather(select_x_axis, duration, c(engiduration, engiprogress, ...))
    # ❌ Creates a column named "select_x_axis" literally
    # NOT using the VALUE of select_x_axis
    
  # Later...
  df %>%
    group_by(project) %>%
    summarise(mean_val = mean(select_x_axis))
    # ❌ Error: object 'select_x_axis' not found
}
```

### Why It Fails:

1. You pass `select_x_axis = "engiprogress"` (a string)
2. dplyr/tidyr treat `select_x_axis` as a **column name**, not a **variable**
3. They look for a column literally called "select_x_axis"
4. That column doesn't exist → Error!

---

## ✅ The Solutions

### Solution 1: `.data[[]]` (Recommended for your case)

```r
report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  df <- df_ibm %>%
    select(project, .data[[select_x_axis]], .data[[select_y_axis]]) %>%
    # ✅ .data[[select_x_axis]] means "get the column whose name is in select_x_axis"
    
    group_by(project) %>%
    summarise(
      mean_x = mean(.data[[select_x_axis]], na.rm = TRUE),
      mean_y = mean(.data[[select_y_axis]], na.rm = TRUE)
    )
  
  return(df)
}
```

### Solution 2: `!!sym()` (For gather/spread operations)

```r
library(rlang)

report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  df <- df_ibm %>%
    gather(key = !!sym(select_x_axis), value, 
           c(engiduration, engiprogress, overallduration))
    # ✅ !!sym() "injects" the variable value as a column name
  
  return(df)
}
```

### Solution 3: `all_of()` (For select() operations)

```r
report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  columns_to_keep <- c("project", "date", select_x_axis, select_y_axis)
  
  df <- df_ibm %>%
    select(all_of(columns_to_keep))
    # ✅ all_of() tells select() these are variable names, not column names
  
  return(df)
}
```

---

## 📊 Complete Examples

### Example 1: Your refProjects Function - BEFORE (Fails)

```r
refProjects_WRONG <- function(df, select_x_axis, select_y_axis) {
  
  result <- df %>%
    gather(key, value, c("cm_actual", "duration_plan")) %>%
    gather(select_x_axis, duration, c(engiduration, engiprogress))
    # ❌ Creates column "select_x_axis" not "engiprogress"
  
  return(result)
}

# Call it
refProjects_WRONG(df, "engiprogress", "cumulative")
# Error: object 'select_x_axis' not found
```

### Example 1: Your refProjects Function - AFTER (Works)

```r
refProjects_FIXED <- function(df, select_x_axis, select_y_axis) {
  library(rlang)
  
  result <- df %>%
    gather(key, value, c("cm_actual", "duration_plan")) %>%
    gather(!!sym(select_x_axis), duration, c(engiduration, engiprogress))
    # ✅ !!sym() uses the VALUE "engiprogress" as column name
  
  return(result)
}

# Call it
refProjects_FIXED(df, "engiprogress", "cumulative")
# ✅ Works!
```

### Example 2: Your live Function - BEFORE (Fails)

```r
report_4_3_8_3_live_WRONG <- function(df_ibm, select_x_axis) {
  
  df <- df_ibm %>%
    select(project, date, select_x_axis) %>%
    # ❌ Looks for column "select_x_axis"
    
    filter(select_x_axis > 50)
    # ❌ Error: object 'select_x_axis' not found
  
  return(df)
}
```

### Example 2: Your live Function - AFTER (Works)

```r
report_4_3_8_3_live_FIXED <- function(df_ibm, select_x_axis) {
  
  df <- df_ibm %>%
    select(project, date, all_of(select_x_axis)) %>%
    # ✅ all_of() interprets select_x_axis as a variable
    
    filter(.data[[select_x_axis]] > 50)
    # ✅ .data[[]] accesses the column by variable name
  
  return(df)
}
```

---

## 🎯 Quick Reference

| Operation | Wrong Way | Right Way |
|-----------|-----------|-----------|
| `select()` | `select(col_name)` | `select(all_of(col_name))` |
| `filter()` | `filter(col_name > 5)` | `filter(.data[[col_name]] > 5)` |
| `summarise()` | `summarise(m = mean(col))` | `summarise(m = mean(.data[[col]]))` |
| `gather()` | `gather(key_var, ...)` | `gather(!!sym(key_var), ...)` |
| `group_by()` | `group_by(col_name)` | `group_by(.data[[col_name]])` |
| `mutate()` | `mutate(new = col * 2)` | `mutate(new = .data[[col]] * 2)` |

---

## 🔧 Fixing Your Actual Code

### Your Original Code (Simplified):

```r
report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  # Problem 1: gather() with variable
  df <- df_ibm %>%
    gather(key, value, c("cm_actual","cm_plan", "engiprogress_actual")) %>%
    spread(key, value) %>%
    gather(select_x_axis, duration, c(engiduration, engiprogress, overallduration))
    # ❌ select_x_axis not evaluated
  
  # Problem 2: summarise() with variable
  if (select_y_axis == "cumulative") {
    df_cumulative <- df %>%
      group_by(project, type, select_x_axis) %>%
      # ❌ This might work...
      summarise(
        mhPerc = cm / tail(na.omit(cm), 1)
      )
  }
  
  return(df)
}
```

### Fixed Version:

```r
report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  library(rlang)
  
  # Fix 1: Use !!sym() for gather()
  df <- df_ibm %>%
    gather(key, value, c("cm_actual","cm_plan", "engiprogress_actual")) %>%
    spread(key, value) %>%
    gather(!!sym(select_x_axis), duration, c(engiduration, engiprogress, overallduration))
    # ✅ Now select_x_axis is properly evaluated
  
  # Fix 2: Keep group_by as is (it's using the column name created above)
  if (select_y_axis == "cumulative") {
    df_cumulative <- df %>%
      group_by(project, type, !!sym(select_x_axis)) %>%
      # ✅ Or you can use !!sym() here too
      summarise(
        mhPerc = cm / tail(na.omit(cm), 1)
      )
  }
  
  return(df)
}
```

---

## 🧪 Test It Yourself

```bash
cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
R --no-save
```

```r
# Load the scoping examples
source('R/scoping_issues.R')
library(palmerpenguins)
library(dplyr)

# Test the wrong way
df <- penguins %>% filter(!is.na(species))
analyze_penguins_WRONG(df, "bill_length_mm", "bill_depth_mm")
# ❌ Error!

# Test the fixed way
analyze_penguins_FIXED(df, "bill_length_mm", "bill_depth_mm")
# ✅ Works!

# See the comparison
show_scoping_issue()
```

---

## 💡 Key Takeaways

1. **The problem**: Tidyverse uses Non-Standard Evaluation (NSE)
2. **The symptom**: "object not found" even though you passed it as argument
3. **The cause**: dplyr looks for literal column names, not variable values
4. **The solution**: Use `.data[[var]]`, `!!sym(var)`, or `all_of(var)`

### When to use which:

- **`.data[[var]]`**: Inside `filter()`, `mutate()`, `summarise()`
- **`!!sym(var)`**: For `gather()`, `spread()`, `group_by()` keys
- **`all_of(var)`**: Inside `select()`

---

## 🚀 Apply to Your Industrial Code

Search your code for patterns like:

```r
# Find these patterns:
gather(select_x_axis, ...)
filter(select_something > value)
summarise(mean(variable_name))
select(..., column_var, ...)

# Replace with:
gather(!!sym(select_x_axis), ...)
filter(.data[[select_something]] > value)
summarise(mean(.data[[variable_name]]))
select(..., all_of(column_var), ...)
```

This will fix your "object not found" errors! 🎉
