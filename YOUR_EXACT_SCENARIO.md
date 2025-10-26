# 🎯 Your Exact Industrial Scenario - Fixed!

## Your Original Problem

You had a function like `report_4_3_8_3_range()` that:
1. Takes `select_x_axis` as a parameter
2. Passes it to child functions
3. Child functions use it with `gather()`, `filter()`, `summarise()`
4. Gets "object not found" error **even though you passed it!**

---

## 🔴 Why Your Code Failed

```r
# Your function signature
report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  # You call it like:
  # report_4_3_8_3_refProjects(df, "engiprogress", "cumulative")
  # So select_x_axis = "engiprogress" (a STRING)
  
  # Then you use it in gather():
  df %>%
    gather(select_x_axis, duration, c(engiduration, engiprogress, overallduration))
    # ❌ gather() thinks "select_x_axis" is a LITERAL column name
    # ❌ It doesn't evaluate it as "engiprogress"
    # ❌ Creates a column named "select_x_axis" instead of "engiprogress"
  
  # Later when you try to use it:
  df %>%
    group_by(project, select_x_axis) %>%
    # ❌ Looks for column "select_x_axis" which doesn't exist!
    summarise(...)
}
```

---

## ✅ The Fix

### Change 1: Use `!!sym()` in `gather()`

```r
library(rlang)

report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  # OLD (WRONG):
  # gather(select_x_axis, duration, ...)
  
  # NEW (CORRECT):
  df %>%
    gather(!!sym(select_x_axis), duration, c(engiduration, engiprogress, overallduration))
    # ✅ !!sym() tells gather: "use the VALUE of select_x_axis"
    # ✅ Creates column named "engiprogress" (the value), not "select_x_axis" (the variable)
}
```

### Change 2: Use `.data[[]]` in `filter()` and `summarise()`

```r
report_4_3_8_3_live <- function(df_ibm, select_x_axis, select_y_axis){
  
  # OLD (WRONG):
  # df %>% filter(select_x_axis > 50)
  
  # NEW (CORRECT):
  df %>%
    filter(.data[[select_x_axis]] > 50)
    # ✅ .data[[]] says: "look up the column whose name is in select_x_axis"
  
  # In summarise:
  df %>%
    group_by(project) %>%
    summarise(
      mean_value = mean(.data[[select_x_axis]], na.rm = TRUE)
      # ✅ Same pattern
    )
}
```

### Change 3: Use `all_of()` in `select()`

```r
report_4_3_8_3_live <- function(df_ibm, select_x_axis, select_y_axis){
  
  # OLD (WRONG):
  # df %>% select(project, date, select_x_axis, select_y_axis)
  
  # NEW (CORRECT):
  df %>%
    select(project, date, all_of(c(select_x_axis, select_y_axis)))
    # ✅ all_of() tells select: "these are variables containing column names"
}
```

---

## 📋 Complete Refactoring Example

### Your Original Code (Simplified):

```r
report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis) {
  
  df <- df_ibm %>%
    select(project, date, OAP1, OAP2, select_x_axis) %>%           # ❌ WRONG
    mutate(cm_actual = cumsum(DPS58))
  
  if (select_y_axis == "cumulative") {
    df_cumulative <- df %>%
      gather(key, value, c("cm_actual", "engiprogress_actual")) %>%
      spread(key, value) %>%
      gather(select_x_axis, duration, c(engiduration, engiprogress)) %>%  # ❌ WRONG
      group_by(project, select_x_axis) %>%                         # ❌ WRONG
      mutate(mhPerc = cm / tail(na.omit(cm), 1)) %>%
      summarise(                                                   
        mhPerc = list(lin_interp(duration, mhPerc, seq(0, 1, 0.01)))
      )
  }
  
  return(df_cumulative)
}
```

### Fixed Version:

```r
library(rlang)  # ⭐ ADD THIS!

report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis) {
  
  df <- df_ibm %>%
    select(project, date, OAP1, OAP2, all_of(select_x_axis)) %>%  # ✅ FIXED
    mutate(cm_actual = cumsum(DPS58))
  
  if (select_y_axis == "cumulative") {
    df_cumulative <- df %>%
      gather(key, value, c("cm_actual", "engiprogress_actual")) %>%
      spread(key, value) %>%
      gather(!!sym(select_x_axis), duration, c(engiduration, engiprogress)) %>%  # ✅ FIXED
      group_by(project, !!sym(select_x_axis)) %>%                  # ✅ FIXED
      mutate(mhPerc = cm / tail(na.omit(cm), 1)) %>%
      summarise(
        mhPerc = list(lin_interp(duration, mhPerc, seq(0, 1, 0.01)))
      )
  }
  
  return(df_cumulative)
}
```

---

## 🔍 Specific Fixes for Your Code Patterns

### Pattern 1: gather() with variable key

```r
# BEFORE:
gather(select_x_axis, duration, c(engiduration, engiprogress, overallduration))

# AFTER:
gather(!!sym(select_x_axis), duration, c(engiduration, engiprogress, overallduration))
```

### Pattern 2: group_by() with variable

```r
# BEFORE:
group_by(project, type, select_x_axis)

# AFTER:
group_by(project, type, !!sym(select_x_axis))
# OR
group_by(project, type, .data[[select_x_axis]])
```

### Pattern 3: filter() with variable

```r
# BEFORE:
filter(select_x_axis > threshold)

# AFTER:
filter(.data[[select_x_axis]] > threshold)
```

### Pattern 4: select() with variables

```r
# BEFORE:
select(project, date, OAP1, OAP2, select_x_axis, select_y_axis)

# AFTER:
select(project, date, OAP1, OAP2, all_of(c(select_x_axis, select_y_axis)))
```

### Pattern 5: mutate() with variable

```r
# BEFORE:
mutate(new_col = select_x_axis * 2)

# AFTER:
mutate(new_col = .data[[select_x_axis]] * 2)
```

---

## 🎯 Your Complete Fixed Function

Based on your code template, here's what it should look like:

```r
library(rlang)  # ⭐ Important!

report_4_3_8_3_range <- function(df_ibm, df_full_range_no_mod = df_ibm, 
                                 select_x_axis, select_y_axis, projs_add, 
                                 referenceProjects, select_end, select_ref_type, 
                                 select_live_type, common_data_date_picker_month, 
                                 date_picker_current_month, addForecast = T, 
                                 returnPlot = T, testAuto = F){
  
  # Your axis mapping logic (this is fine as-is)
  x_axis_temp = ""
  if(select_x_axis == 'engineering_progress') {
    x_axis_temp = 'engiprogress'
  } else if (select_x_axis == 'engineering_duration') {
    x_axis_temp = 'engiduration'
  } else if (select_x_axis == 'overall_progress') {
    x_axis_temp = 'overallprogress'
  } else if (select_x_axis == 'overall_duration') {
    x_axis_temp = 'overallduration'
  }
  select_x_axis <- x_axis_temp
  
  # Data preparation (fix select if needed)
  if(addForecast == T){
    df_4_3_8_3 = df_full_range_no_mod %>%
      ungroup() %>%
      select(project, date, reportdate, OAP2, OAP3, OAP12, OAP30, DPS59, current_month) %>%
      left_join(df_ibm %>% select(project, date, OAP2, OAP3, OAP12, OAP30, DPS59, DPS60), 
                by = c('project', 'date'))
  }
  
  # Call child functions - pass variables correctly
  df_refProjects = report_4_3_8_3_refProjects(
    df_ibm %>% filter(reportdate %in% as.Date(date_picker_current_month) & 
                      project %in% referenceProjects),
    select_x_axis,   # ✅ This is fine
    select_y_axis    # ✅ This is fine
  )
  
  # Live dataframe
  df_live = report_4_3_8_3_live(df_ibm = df_ibm, select_x_axis = select_x_axis, 
                                addForecast = addForecast)
  
  # The rest of your logic...
  if(returnPlot == T){
    df_refclass = report_4_3_8_3_refClass(df_refProjects)
    results_4_3_8_3 = report_4_3_8_3_plotting(df_refclass, df_refProjects, df_live,
                                              df_ibm, projs_add, select_ref_type,
                                              select_live_type, select_x_axis,
                                              select_y_axis, df_testAuto_4_3_8_3)
  }
  
  return(results_4_3_8_3)
}

# ⭐ NOW FIX YOUR CHILD FUNCTIONS:

report_4_3_8_3_refProjects <- function(df_ibm, select_x_axis, select_y_axis){
  
  df = df_ibm %>%
    ungroup() %>%
    select(project, OAP1, OAP2, OAP11, OAP12, DPS58, DPS59, date, reportdate, 
           current_month, all_of(select_x_axis)) %>%  # ✅ FIXED
    mutate(cm_actual = cumsum(DPS58))
  
  if (select_y_axis == "cumulative") {
    df_cumulative <- df %>%
      gather(key, value, c("cm_actual", "engiprogress_actual")) %>%
      spread(key, value) %>%
      gather(!!sym(select_x_axis), duration, c(engiduration, engiprogress, ...)) %>%  # ✅ FIXED
      group_by(project, !!sym(select_x_axis)) %>%  # ✅ FIXED
      mutate(mhPerc = cm / tail(na.omit(cm), 1))
  }
  
  return(df_cumulative)
}
```

---

## ✅ Summary

**Your Problem**: Variables passed as arguments not recognized in dplyr/tidyr functions

**Root Cause**: Non-Standard Evaluation (NSE) in tidyverse

**Solutions**:
1. Use `!!sym(var)` in `gather()`, `spread()`, `group_by()`
2. Use `.data[[var]]` in `filter()`, `mutate()`, `summarise()`
3. Use `all_of(var)` in `select()`
4. Add `library(rlang)` at the top

**Apply to ALL your functions**:
- `report_4_3_8_3_range()`
- `report_4_3_8_3_refProjects()`
- `report_4_3_8_3_live()`
- `report_4_3_8_3_plotting()`
- Any function that uses variable column names!

This will fix your "object not found" errors! 🎉
