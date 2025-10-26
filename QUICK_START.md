# ⚡ Quick Start Guide

## 🎯 Fix "Function Not Found" Error - 3 Steps

```bash
# Step 1: Start R
cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
R --no-save

# Step 2: Load everything (DO THIS FIRST!)
source('dev_interactive.R')

# Step 3: Now run your code!
p1 <- plot_scatter(df)
print(p1)
```

## 📚 Files to Help You

| File | Purpose |
|------|---------|
| `dev_interactive.R` | **Run this first** - Loads all functions |
| `example_interactive_session.R` | Examples to select and run |
| `INTERACTIVE_DEVELOPMENT.md` | Full guide for interactive work |
| `CURSOR_WORKFLOW.md` | Step-by-step visual workflow |
| `scripts/main.R` | Run complete analysis |

## 🚀 Common Commands

```r
# INITIALIZATION (always first!)
source('dev_interactive.R')

# Check what's loaded
ls()

# Check if function exists
exists("your_function_name")

# Reload after editing a file
source('R/your_file.R')

# Clear everything and restart
rm(list=ls())
source('dev_interactive.R')
```

## 🎯 Workflow Summary

```
1. Start R console
   ↓
2. source('dev_interactive.R')  ← CRITICAL!
   ↓
3. Select and run code chunks
   ↓
4. If you edit a file, reload it with source()
```

## 💡 Remember

- **ALWAYS** run `source('dev_interactive.R')` first
- **NEVER** skip initialization
- **RELOAD** files after editing them
- **USE** `ls()` to verify functions are loaded

Done! 🎉
