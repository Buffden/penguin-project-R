# 🚀 Cursor R Development Setup Guide

## ✅ Installation Complete!

All necessary extensions and packages have been installed. Here's your complete setup guide:

## 📦 Installed Extensions (Install these in Cursor)

### Essential Extensions:
1. **R** by REditorSupport - Primary R language support
2. **R LSP Client** - Language Server Protocol for R
3. **R Debugger** - Debugging support for R
4. **R Markdown** - R Markdown file support

### Optional but Recommended:
- **radian** - Enhanced R console
- **GitLens** - Enhanced Git capabilities
- **Rainbow CSV** - Better CSV file viewing

## 🛠️ Installed R Packages

All these packages are now available:
- `languageserver` - Language Server Protocol
- `devtools` - Development tools
- `roxygen2` - Documentation
- `testthat` - Testing framework
- `lintr` - Code linting
- `styler` - Code formatting
- All project dependencies (tidymodels, ggplot2, etc.)

## 🎯 How to Use R in Cursor

### 1. **Run the Main Project**
```bash
# In terminal
cd "/Users/harshwardhanpatil/Work/R Projects/penguin-project"
R --vanilla -e "source('scripts/main.R')"
```

### 2. **Interactive R Console**
- Open terminal in Cursor (`Ctrl/Cmd + ``)
- Type `R` to start R console
- Use `q()` to quit

### 3. **Run Individual Files**
- Right-click on any `.R` file → "Run in Terminal"
- Or use `Ctrl/Cmd + Shift + P` → "Tasks: Run Task" → "Run Current R File"

### 4. **Available Tasks** (Ctrl/Cmd + Shift + P → "Tasks: Run Task")
- **Run Main Script** - Executes the complete analysis
- **Start R Console** - Opens interactive R session
- **Run Current R File** - Runs the currently open R file
- **Lint R Files** - Checks code quality

### 5. **Debugging**
- Set breakpoints by clicking left margin
- Press `F5` to start debugging
- Use debug configurations in `.vscode/launch.json`

## 🔧 Configuration Files Created

- `.vscode/settings.json` - Cursor settings for R
- `.vscode/launch.json` - Debug configurations
- `.vscode/tasks.json` - Task definitions
- `setup.R` - Environment setup script

## 🎨 Features Available

### Code Intelligence:
- ✅ Syntax highlighting
- ✅ Auto-completion
- ✅ Function signatures
- ✅ Error highlighting
- ✅ Go to definition
- ✅ Find references

### Development Tools:
- ✅ Integrated terminal
- ✅ Git integration
- ✅ Code linting
- ✅ Debugging
- ✅ Task runner

### Project Management:
- ✅ File explorer
- ✅ Search across files
- ✅ Multi-file editing
- ✅ Split panes

## 🚀 Quick Start Commands

```bash
# Run the complete analysis
R --vanilla -e "source('scripts/main.R')"

# Start interactive R session
R --no-save

# Test setup
R --vanilla -e "source('setup.R')"

# Check project status
ls -la output/
```

## 🎯 Keyboard Shortcuts

- `Ctrl/Cmd + Shift + P` - Command palette
- `Ctrl/Cmd + `` - Toggle terminal
- `F5` - Start debugging
- `Ctrl/Cmd + Shift + F10` - Run current file
- `Ctrl/Cmd + /` - Toggle line comment

## 🔍 Troubleshooting

### If R Language Server doesn't work:
1. Restart Cursor
2. Run `R --vanilla -e "library(languageserver)"`
3. Check `.vscode/settings.json` paths

### If packages aren't found:
1. Run `source('setup.R')` to reinstall
2. Check `renv::status()` for environment issues

### If tasks don't work:
1. Check `.vscode/tasks.json` configuration
2. Verify R is in PATH: `which R`

## 🎉 You're Ready!

Your Cursor R development environment is fully configured. You can now:
- Edit R files with full IntelliSense
- Run and debug R code
- Use integrated terminal
- Manage the project with Git
- Enjoy AI-powered coding assistance

**Next Steps:**
1. Open `scripts/main.R` and try running it
2. Explore the R functions in the `R/` folder
3. Check the generated outputs in `output/`
4. Experiment with the interactive R console

Happy coding! 🐧📊
