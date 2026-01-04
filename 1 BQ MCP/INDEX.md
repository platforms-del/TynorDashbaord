# BigQuery MCP Setup - Documentation Index

Welcome! This folder contains everything you need to set up BigQuery MCP for this and future projects.

## 📖 Documentation Files

### 🚀 Quick Start (Start Here!)

1. **[COPY-THIS-PROMPT.txt](COPY-THIS-PROMPT.txt)** ⭐ START HERE
   - Single prompt to copy/paste for new projects
   - Simplest way to set up BQ MCP
   - Just replace values in brackets and go!

2. **[QUICK-SETUP-PROMPT.md](QUICK-SETUP-PROMPT.md)**
   - Multiple prompt variations
   - Examples for different scenarios
   - Verification checklist

### 📚 Detailed Guides

3. **[BQ-MCP-Setup-Guide.md](BQ-MCP-Setup-Guide.md)**
   - Complete step-by-step manual setup
   - Troubleshooting guide
   - Security best practices
   - Multiple projects setup

4. **[README.md](README.md)**
   - Tynor project-specific documentation
   - Current configuration details
   - Status and next steps

### 🔧 Templates

5. **[TEMPLATE-toolbox-wrapper.sh](TEMPLATE-toolbox-wrapper.sh)**
   - Template wrapper script
   - Replace placeholders for new projects

6. **[TEMPLATE-mcp-config.json](TEMPLATE-mcp-config.json)**
   - Template MCP configuration
   - Use as reference for ~/.cursor/mcp.json

## 🛠️ Working Files (This Project)

- `toolbox` - Google Cloud toolbox binary (86MB)
- `toolbox-wrapper.sh` - Wrapper script for Tynor project
- `tynor-481211-2bfd5aa73b62.json` - Service account credentials (excluded from git)
- `mcp-config.json` - Reference configuration
- `toolbox-mcp.log` - Log file (auto-generated)

## 🔨 Helper Scripts

- `setup-mcp.sh` - Verification script
- `restart-mcp.sh` - Cleanup script for troubleshooting

## 🎯 Quick Reference

### For Setting Up a New Project:

**Simplest way:**
1. Open `COPY-THIS-PROMPT.txt`
2. Copy the prompt
3. Replace values in [BRACKETS]
4. Paste to AI assistant
5. Follow post-setup instructions

**With attached JSON file:**
```
@your-service-account.json - Set up BigQuery MCP using Tynor setup as template. Project folder: /path/to/project
```

### For Troubleshooting:

1. Check `README.md` troubleshooting section
2. Run `./restart-mcp.sh`
3. Refer to `BQ-MCP-Setup-Guide.md` for detailed solutions

### For Manual Setup:

Follow step-by-step instructions in `BQ-MCP-Setup-Guide.md`

## 📁 Files You Can Copy to New Projects

When setting up manually, copy these to your new project:

- ✅ `toolbox` (binary)
- ✅ `TEMPLATE-toolbox-wrapper.sh` (rename and edit)
- ✅ `restart-mcp.sh` (helper script)
- ✅ `.gitignore` (security)
- ✅ All documentation files (optional but helpful)

## 🔐 Security Notes

- Never commit `*.json` files (credentials) to git
- `.gitignore` is configured to exclude credentials
- Keep service account permissions minimal
- Rotate credentials periodically

## 🆘 Need Help?

1. **Connection issues?** → Run `./restart-mcp.sh` and restart Cursor
2. **JSON errors?** → Check `toolbox-mcp.log` and `BQ-MCP-Setup-Guide.md`
3. **Permission errors?** → Verify service account has BigQuery roles
4. **Setup questions?** → Read `BQ-MCP-Setup-Guide.md` (comprehensive)

---

**Created:** December 2024  
**Toolbox Version:** 0.7.0  
**Project:** Tynor (tynor-481211)

