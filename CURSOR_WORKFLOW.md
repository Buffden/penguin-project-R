# 🎯 Step-by-Step: Running R Code Interactively in Cursor

## 🚨 **Your Error: "select_x_axis not found"**

**Why it happens:** You're trying to use a function before loading the file that contains it.

**Solution:** Load all function files FIRST, then run your code.

---

## ✅ **The Correct Workflow (Do This Every Time)**

### **Step 1: Open Terminal in Cursor**
Press: `Ctrl/Cmd + `` (backtick key)

### **Step 2: Navigate to Project**
```bash
cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
```

### **Step 3: Start R Console**
```bash
R --no-save
```

### **Step 4: Load Everything (DO THIS FIRST!)**
```r
source('dev_interactive.R')
```

You'll see:
```
✓ Available functions:
  - load_data()
  - validate_data(df)
  - plot_scatter(df)
  ... etc
✓ Data loaded: 344 rows
✓ Interactive session ready!
```

### **Step 5: Now Run Any Code!**
Select code in your file and run it:
```r
# This will work now!
p1 <- plot_scatter(df)
print(p1)
```

---

## 📹 **Visual Example**

```
┌─────────────────────────────────────────────────────────┐
│ CURSOR WINDOW                                           │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  📄 File: R/your_analysis.R                             │
│  ┌───────────────────────────────────────────────────┐ │
│  │ # Your analysis code                              │ │
│  │ result <- select_x_axis(data)  # ❌ ERROR!        │ │
│  │                                                    │ │
│  └───────────────────────────────────────────────────┘ │
│                                                         │
│  TERMINAL                                               │
│  ┌───────────────────────────────────────────────────┐ │
│  │ > R --no-save                                     │ │
│  │ > source('dev_interactive.R')  # ✅ Load first!   │ │
│  │ ✓ Interactive session ready!                      │ │
│  │ >                                                 │ │
│  └───────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────┘
```

---

## 🎬 **Complete Example Session**

Open terminal and follow these commands:

```bash
# Step 1: Navigate and start R
cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
R --no-save
```

```r
# Step 2: Load everything (copy-paste this)
source('dev_interactive.R')

# Step 3: Verify functions are loaded
ls()  # Should show: df, load_data, plot_scatter, etc.

# Step 4: Now run your code
head(df)
summary(df)

# Step 5: Test functions
p1 <- plot_scatter(df)
print(p1)

# Step 6: More analysis
table(df$species)
mean(df$bill_length_mm, na.rm = TRUE)

# Step 7: Save results
ggsave("my_plot.png", p1, width = 8, height = 6)
```

---

## 🔧 **For Your Industrial Application**

If you're working on an industrial project with `select_x_axis()`:

### **1. Create an Init File:**
```r
# init_project.R

# Load all packages
library(your_packages_here)

# Source all function files
source("R/utils.R")          # Contains select_x_axis
source("R/processing.R")     # Contains other functions
source("R/visualization.R")  # Contains plotting functions

# Load data
data <- read.csv("data/your_data.csv")

cat("✓ Project initialized!\n")
```

### **2. Your Workflow:**
```r
# ALWAYS RUN THIS FIRST:
source('init_project.R')

# Now you can run any code:
result <- select_x_axis(data)  # ✅ Works!
plot_results(result)            # ✅ Works!
```

---

## 💡 **Keyboard Shortcuts in Cursor**

- `Ctrl/Cmd + Enter` - Run selected code (send to terminal)
- `Ctrl/Cmd + `` - Toggle terminal
- `Ctrl/Cmd + Shift + C` - Comment/uncomment code
- `F5` - Start debugging

---

## 🐛 **Debugging Tips**

### **Check if function is loaded:**
```r
exists("select_x_axis")  # Should return TRUE
ls()                     # List all loaded objects
```

### **Find where function is defined:**
```bash
# In terminal (not R)
grep -r "select_x_axis" R/
```

### **Reload after editing:**
```r
# If you edit a function file, reload it
source('R/utils.R')
```

### **Clear and restart:**
```r
# Clear everything and start fresh
rm(list = ls())
source('dev_interactive.R')
```

---

## ✅ **Checklist Before Running Code**

- [ ] Terminal is open
- [ ] R console is running (`R --no-save`)
- [ ] Init script is loaded (`source('dev_interactive.R')`)
- [ ] Functions are available (`ls()` shows them)
- [ ] Now select and run your code!

---

## 🎯 **Remember:**

1. **ALWAYS** load functions before using them
2. **ALWAYS** run init script at the start of your session
3. **NEVER** select and run code without loading dependencies first
4. **RELOAD** files after editing them
5. **USE** `ls()` to check what's loaded

This workflow will prevent "function not found" errors! 🚀
