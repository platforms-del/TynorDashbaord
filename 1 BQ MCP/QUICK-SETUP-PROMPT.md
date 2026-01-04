# 🚀 Quick Setup Prompt for New Projects

Copy and paste this prompt to set up BigQuery MCP for any new project. Just update the values in brackets.

---

## Simple One-Line Prompt

```
Set up BigQuery MCP for my project using the service account JSON at [PATH_TO_JSON] in folder [PROJECT_FOLDER]. Copy toolbox from existing setup, create wrapper script, update ~/.cursor/mcp.json, and create all helper scripts.
```

---

## Detailed Setup Prompt

```
I need to set up BigQuery MCP integration for a new project.

PROJECT DETAILS:
- Project Name: [YOUR_PROJECT_NAME]
- Service Account JSON: [PATH_TO_SERVICE_ACCOUNT_JSON]
- Project Folder: [PATH_TO_PROJECT_FOLDER]
- GCP Project ID: [Extract from JSON or specify: your-gcp-project-id]

REQUIREMENTS:
1. Create "BQ MCP" subfolder in the project directory
2. Copy the Google Cloud toolbox binary from: [PATH_TO_EXISTING_TOOLBOX]
   OR download fresh from: https://storage.googleapis.com/genai-toolbox/v0.7.0/darwin/arm64/toolbox
3. Copy the service account JSON to the BQ MCP folder
4. Create toolbox-wrapper.sh with correct project ID and credentials path
5. Update ~/.cursor/mcp.json with new MCP server entry named "bigquery-[PROJECT_NAME]"
6. Create helper scripts:
   - setup-mcp.sh (verification script)
   - restart-mcp.sh (cleanup script for troubleshooting)
7. Create .gitignore to exclude:
   - *.json (credentials)
   - toolbox (binary)
   - *.log (log files)
8. Create README.md with project-specific documentation
9. Make all scripts executable (chmod +x)
10. Remove macOS quarantine attributes from toolbox binary (xattr -cr)

CONFIGURATION:
- Use bash wrapper script approach (same as JSLL project)
- Use absolute paths in ~/.cursor/mcp.json
- Log to toolbox-mcp.log in the BQ MCP folder
- Server name format: "bigquery-[PROJECT_NAME]"

After setup, provide instructions to:
1. Kill any existing toolbox processes
2. Completely quit Cursor (Cmd+Q)
3. Restart Cursor
4. Verify MCP server connection

Use the working Tynor setup as reference template.
```

---

## Even Simpler Version (With Attached Files)

When you have the service account JSON file attached:

```
@[SERVICE_ACCOUNT_JSON_FILE] - Set up BigQuery MCP for this project using the same approach as the working Tynor setup. Project folder: [PATH_TO_PROJECT_FOLDER]
```

---

## Example Usage

### Example 1: New E-commerce Project
```
Set up BigQuery MCP for my project using the service account JSON at ~/Downloads/ecommerce-analytics-credentials.json in folder ~/Projects/EcommerceAnalytics. Copy toolbox from ~/Projects/Tynor/BQ MCP/toolbox, create wrapper script, update ~/.cursor/mcp.json, and create all helper scripts.
```

### Example 2: Marketing Analytics Project  
```
I need to set up BigQuery MCP integration for a new project.

PROJECT DETAILS:
- Project Name: MarketingAnalytics
- Service Account JSON: ~/Keys/marketing-analytics-sa.json
- Project Folder: ~/Work/MarketingAnalytics
- GCP Project ID: marketing-analytics-prod-2024

REQUIREMENTS:
[Copy the full detailed requirements from above]
```

### Example 3: With Attached File
```
@marketing-sa-key.json - Set up BigQuery MCP for this project using the same approach as the working Tynor setup. Project folder: ~/Projects/Marketing
```

---

## 📝 Quick Checklist for Manual Setup

Use this checklist if setting up manually:

```
PROJECT: ___________________
GCP PROJECT ID: ___________________
CREDENTIALS FILE: ___________________

STEPS:
[ ] Created BQ MCP folder
[ ] Copied toolbox binary (86MB)
[ ] Made toolbox executable: chmod +x toolbox
[ ] Removed quarantine: xattr -cr toolbox
[ ] Copied service account JSON
[ ] Created toolbox-wrapper.sh with correct paths
[ ] Made wrapper executable: chmod +x toolbox-wrapper.sh
[ ] Created .gitignore
[ ] Created restart-mcp.sh and made executable
[ ] Updated ~/.cursor/mcp.json with new server
[ ] Verified JSON syntax is valid
[ ] Killed existing toolbox processes: pkill -9 -f toolbox
[ ] Quit Cursor completely (Cmd+Q)
[ ] Restarted Cursor
[ ] Verified MCP server shows as connected
[ ] Tested with sample query
```

---

## 🔧 After Setup Verification

Run these commands to verify setup:

```bash
# Navigate to project
cd [PROJECT_FOLDER]/BQ\ MCP

# Check files exist
ls -lh toolbox                    # Should be ~86MB
ls -lh toolbox-wrapper.sh         # Should be executable
ls -lh *.json                     # Should see credentials

# Check executable permissions
test -x toolbox && echo "✅ toolbox is executable" || echo "❌ toolbox not executable"
test -x toolbox-wrapper.sh && echo "✅ wrapper is executable" || echo "❌ wrapper not executable"

# Verify toolbox version
./toolbox --version

# Check MCP config
grep -A 10 "bigquery-[PROJECT_NAME]" ~/.cursor/mcp.json

# Clear any running processes
pkill -9 -f toolbox

# Ready to restart Cursor
echo "Ready! Now quit Cursor (Cmd+Q) and restart."
```

---

## 💡 Tips

1. **Keep one toolbox binary** and copy it to new projects (saves time)
2. **Use consistent naming:** `bigquery-[projectname]` for server names
3. **Always use absolute paths** in ~/.cursor/mcp.json
4. **Test immediately** after setup to catch issues early
5. **Document project-specific details** in the project's README

---

**Template Version:** 1.0  
**Last Updated:** December 2024  
**Compatible With:** Cursor IDE, Google Cloud Toolbox v0.7.0+

