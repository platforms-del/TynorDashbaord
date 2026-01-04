# BigQuery MCP Setup - Tynor Project

This directory contains the BigQuery MCP (Model Context Protocol) configuration for the Tynor project.

## 📚 Documentation

- **[BQ-MCP-Setup-Guide.md](BQ-MCP-Setup-Guide.md)** - Complete step-by-step setup guide for any project
- **[QUICK-SETUP-PROMPT.md](QUICK-SETUP-PROMPT.md)** - Copy-paste prompts for quick setup of new projects
- **README.md** (this file) - Tynor project-specific information

## Service Account

The service account JSON file (`tynor-481211-2bfd5aa73b62.json`) contains the credentials for accessing BigQuery.

**Project ID:** `tynor-481211`  
**Service Account:** `bqcursormcpyk@tynor-481211.iam.gserviceaccount.com`

## Files in This Directory

- `tynor-481211-2bfd5aa73b62.json` - Service account credentials
- `toolbox` - Google Cloud toolbox binary (86MB)
- `toolbox-wrapper.sh` - Wrapper script for MCP integration
- `toolbox-mcp.log` - Log file for toolbox operations
- `mcp-config.json` - Reference configuration
- `setup-mcp.sh` - Setup verification script
- `README.md` - This file

## Configuration

The MCP server uses Google Cloud's `toolbox` binary (same as the JSLL project setup) with a wrapper script.

**Configuration Details:**
- **Command:** Bash wrapper script (`toolbox-wrapper.sh`)
- **Toolbox Binary:** Google Cloud toolbox for BigQuery MCP
- **Credentials:** Service account JSON file in this directory
- **Project:** `tynor-481211`

## Setup Instructions

### Option 1: Quick Setup Script

Run the setup script to verify configuration:

```bash
cd "BQ MCP"
./setup-mcp.sh
```

### Option 2: Manual Configuration in Cursor

1. **Open Cursor Settings:**
   - Press `Cmd+,` (Mac) or `Ctrl+,` (Windows/Linux)
   - Or go to: Cursor → Settings → Features → Model Context Protocol

2. **Add BigQuery MCP Server:**
   - Click "Add MCP Server" or edit the MCP servers configuration
   - Use the following configuration (also available in `mcp-config.json`):

   ```json
   {
     "bigquery-tynor": {
       "command": "/bin/bash",
       "args": [
         "${workspaceFolder}/BQ MCP/toolbox-wrapper.sh"
       ],
       "env": {
         "BIGQUERY_PROJECT": "tynor-481211",
         "GOOGLE_APPLICATION_CREDENTIALS": "${workspaceFolder}/BQ MCP/tynor-481211-2bfd5aa73b62.json"
       }
     }
   }
   ```

3. **Verify Service Account Permissions:**
   Ensure the service account has the necessary BigQuery permissions:
   - `roles/bigquery.dataViewer` (to read data)
   - `roles/bigquery.jobUser` (to run queries)
   - `roles/bigquery.user` (for general BigQuery access)

4. **Restart Cursor:**
   After configuration, restart Cursor to load the MCP server.

5. **Test Connection:**
   Once Cursor restarts, you should be able to use BigQuery MCP tools to:
   - List datasets
   - Query tables
   - Get table schemas
   - Execute SQL queries

## Security Notes

- The service account JSON file contains sensitive credentials
- Do not commit this file to version control
- Ensure proper access controls on this directory
- Rotate credentials periodically as per security best practices

## Troubleshooting

If the MCP server doesn't connect:

1. **Kill existing toolbox processes:** Multiple instances can conflict
   ```bash
   pkill -9 -f toolbox
   ```

2. **Check the log file:** Review `toolbox-mcp.log` for error messages
   - Look for "address already in use" errors
   - Check for "operation not permitted" errors

3. **Verify files exist:**
   - Service account JSON: `tynor-481211-2bfd5aa73b62.json`
   - Toolbox binary: `toolbox` (should be 86MB)
   - Wrapper script: `toolbox-wrapper.sh` (should be executable)

4. **Check permissions:**
   - Service account needs BigQuery permissions
   - Wrapper script needs execute permissions (`chmod +x`)
   - Toolbox binary should NOT have macOS quarantine attributes

5. **Restart Cursor:** After configuration changes or if you see JSON parsing errors:
   - Completely quit Cursor (Cmd+Q, not just close window)
   - Kill any lingering toolbox processes
   - Restart Cursor

6. **Check Cursor's MCP logs:** In Cursor, view MCP server logs for connection errors
   - Look for "is not valid JSON" errors - indicates toolbox showing help instead of running
   - This usually means port conflicts or multiple instances running

## Current Status

✅ **Configuration Complete**
- MCP server `bigquery-tynor` configured in `~/.cursor/mcp.json`
- Toolbox binary (v0.7.0) copied and ready
- Wrapper script created and executable
- Service account credentials in place
- All conflicting toolbox processes cleared

🔄 **Next Action Required - IMPORTANT**

1. **Quit Cursor Completely:**
   - Press `Cmd+Q` (Mac) to fully quit Cursor
   - Do NOT just close the window - must fully quit the app
   
2. **Wait 2-3 seconds**

3. **Restart Cursor**

4. **Verify MCP Server:**
   - Open MCP settings in Cursor
   - Check that `bigquery-tynor` shows as connected
   - Test with a BigQuery query

### Quick Cleanup Script

If you encounter connection issues later, run:
```bash
./restart-mcp.sh
```

This will kill any conflicting toolbox processes.

