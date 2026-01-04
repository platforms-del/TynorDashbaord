# BigQuery MCP Setup Guide for Any Project

This guide provides step-by-step instructions and a reusable prompt to set up BigQuery MCP integration with Cursor for any Google Cloud project.

## 📋 Prerequisites

Before starting, ensure you have:

1. **Google Cloud Service Account JSON file** with BigQuery permissions
2. **Google Cloud Toolbox binary** (download once, reuse for all projects)
3. **Cursor IDE** installed
4. **Project folder** where you want to set up BQ MCP

## 🎯 Simple Setup Prompt (Copy & Paste)

Use this prompt with your AI assistant to set up BigQuery MCP for a new project:

```
I need to set up BigQuery MCP for my project. Here are the details:

Project Name: [YOUR_PROJECT_NAME]
Service Account JSON File: [PATH_TO_JSON_FILE]
Project Folder: [PATH_TO_PROJECT_FOLDER]

Please:
1. Create a "BQ MCP" folder in my project directory
2. Copy the Google Cloud toolbox binary from the existing setup
3. Create the toolbox wrapper script for this project
4. Update ~/.cursor/mcp.json with a new MCP server entry
5. Create all necessary documentation and helper scripts
6. Set up .gitignore to exclude credentials

Use the same toolbox-based approach as the working JSLL project setup.
```

## 📁 Required Files Structure

After setup, your project should have this structure:

```
Your-Project/
└── BQ MCP/
    ├── toolbox                      # Google Cloud toolbox binary (86MB)
    ├── toolbox-wrapper.sh           # Wrapper script for MCP integration
    ├── your-project-credentials.json # Service account JSON (DO NOT COMMIT)
    ├── toolbox-mcp.log              # Log file (auto-generated)
    ├── mcp-config.json              # Configuration reference
    ├── setup-mcp.sh                 # Setup verification script
    ├── restart-mcp.sh               # Cleanup script for troubleshooting
    ├── README.md                    # Project-specific documentation
    └── .gitignore                   # Excludes credentials and logs
```

## 🔧 Manual Setup Steps

### Step 1: Create BQ MCP Folder

```bash
mkdir -p "Your-Project/BQ MCP"
cd "Your-Project/BQ MCP"
```

### Step 2: Copy or Download Toolbox Binary

**Option A: Copy from existing setup**
```bash
cp "/path/to/existing/project/BQ MCP/toolbox" .
```

**Option B: Download fresh copy (macOS ARM64)**
```bash
curl -o toolbox https://storage.googleapis.com/genai-toolbox/v0.7.0/darwin/arm64/toolbox
chmod +x toolbox
xattr -cr toolbox  # Remove macOS quarantine attributes
```

**For other platforms:**
- Linux AMD64: `https://storage.googleapis.com/genai-toolbox/v0.7.0/linux/amd64/toolbox`
- Windows: Download appropriate version from Google Cloud documentation

### Step 3: Place Service Account JSON

Copy your service account JSON file to the BQ MCP folder:
```bash
cp /path/to/your-service-account.json "BQ MCP/your-project-credentials.json"
```

### Step 4: Create Toolbox Wrapper Script

Create `toolbox-wrapper.sh`:

```bash
#!/bin/bash

# Wrapper script for toolbox MCP server
# Replace PROJECT_ID and CREDENTIALS_FILE with your values

TOOLBOX_DIR="$(dirname "$0")"

# Set BigQuery project ID
# Priority: 1. Environment variable, 2. Service account JSON, 3. Default
if [ -z "$BIGQUERY_PROJECT" ]; then
  # Try to extract from service account JSON if available
  if [ -f "$TOOLBOX_DIR/YOUR_CREDENTIALS_FILE.json" ]; then
    BIGQUERY_PROJECT=$(grep -o '"project_id"[[:space:]]*:[[:space:]]*"[^"]*"' "$TOOLBOX_DIR/YOUR_CREDENTIALS_FILE.json" | cut -d'"' -f4)
  fi
  # Fallback to default
  BIGQUERY_PROJECT="${BIGQUERY_PROJECT:-YOUR_PROJECT_ID}"
fi

export BIGQUERY_PROJECT
export GOOGLE_APPLICATION_CREDENTIALS="${GOOGLE_APPLICATION_CREDENTIALS:-$TOOLBOX_DIR/YOUR_CREDENTIALS_FILE.json}"

# Verify credentials file exists
if [ ! -f "$GOOGLE_APPLICATION_CREDENTIALS" ]; then
  echo "ERROR: Service account credentials not found at $GOOGLE_APPLICATION_CREDENTIALS" >&2
  exit 1
fi

# Run toolbox in stdio mode (no port needed for MCP communication)
# Redirect logs to a file instead of suppressing them
# Note: Toolbox reads BIGQUERY_PROJECT from environment for BigQuery operations
exec "$TOOLBOX_DIR/toolbox" --prebuilt bigquery --stdio 2>> "$TOOLBOX_DIR/toolbox-mcp.log"
```

Make it executable:
```bash
chmod +x toolbox-wrapper.sh
```

### Step 5: Create .gitignore

Create `.gitignore` to protect credentials:

```gitignore
# Service account credentials - DO NOT COMMIT
*.json

# Toolbox binary - large file, download separately
toolbox

# Log files
*.log
```

### Step 6: Update Cursor MCP Configuration

Edit `~/.cursor/mcp.json` and add your project's MCP server:

```json
{
  "mcpServers": {
    "bigquery-YOUR_PROJECT_NAME": {
      "command": "/bin/bash",
      "args": [
        "/full/path/to/Your-Project/BQ MCP/toolbox-wrapper.sh"
      ],
      "env": {
        "BIGQUERY_PROJECT": "your-gcp-project-id",
        "GOOGLE_APPLICATION_CREDENTIALS": "/full/path/to/Your-Project/BQ MCP/your-credentials.json"
      }
    }
  }
}
```

**Important:** Use absolute paths, not relative paths.

### Step 7: Create Helper Scripts

**restart-mcp.sh** (for troubleshooting):
```bash
#!/bin/bash

echo "🧹 Cleaning up MCP BigQuery Toolbox processes..."
TOOLBOX_PIDS=$(pgrep -f "toolbox.*bigquery" 2>/dev/null)

if [ -n "$TOOLBOX_PIDS" ]; then
    echo "Found running toolbox processes: $TOOLBOX_PIDS"
    pkill -9 -f "toolbox.*bigquery"
    sleep 1
    echo "✅ Killed toolbox processes"
else
    echo "ℹ️  No toolbox processes found running"
fi

echo ""
echo "🔄 Next steps:"
echo "1. Quit Cursor completely (Cmd+Q)"
echo "2. Wait 2-3 seconds"
echo "3. Restart Cursor"
```

Make it executable:
```bash
chmod +x restart-mcp.sh
```

### Step 8: Restart Cursor

1. **Completely quit Cursor** (Cmd+Q on Mac, not just close window)
2. **Wait 2-3 seconds**
3. **Restart Cursor**
4. **Verify** the new MCP server appears in Cursor's MCP settings

## 🧪 Testing the Setup

After restarting Cursor, test the MCP connection:

1. Open MCP settings in Cursor
2. Look for `bigquery-YOUR_PROJECT_NAME` in the server list
3. Check that it shows as "Connected"
4. Try a simple BigQuery query to verify

## 📝 Configuration Template

Save this as `mcp-config.json` for reference:

```json
{
  "mcpServers": {
    "bigquery-YOUR_PROJECT": {
      "command": "/bin/bash",
      "args": [
        "${workspaceFolder}/BQ MCP/toolbox-wrapper.sh"
      ],
      "env": {
        "BIGQUERY_PROJECT": "your-gcp-project-id",
        "GOOGLE_APPLICATION_CREDENTIALS": "${workspaceFolder}/BQ MCP/your-credentials.json"
      }
    }
  }
}
```

## 🔍 Extracting Project Details from Service Account JSON

To get your project ID from the JSON file:

```bash
grep -o '"project_id"[[:space:]]*:[[:space:]]*"[^"]*"' your-credentials.json | cut -d'"' -f4
```

To get your service account email:

```bash
grep -o '"client_email"[[:space:]]*:[[:space:]]*"[^"]*"' your-credentials.json | cut -d'"' -f4
```

## ⚠️ Common Issues & Solutions

### Issue 1: "is not valid JSON" errors in MCP logs

**Cause:** Multiple toolbox processes running or port conflicts

**Solution:**
```bash
./restart-mcp.sh
# Then completely quit and restart Cursor
```

### Issue 2: "Address already in use" errors

**Cause:** Toolbox process still running from previous session

**Solution:**
```bash
pkill -9 -f "toolbox.*bigquery"
# Restart Cursor
```

### Issue 3: MCP server not appearing in Cursor

**Cause:** Configuration error or Cursor not fully restarted

**Solution:**
1. Check `~/.cursor/mcp.json` syntax (must be valid JSON)
2. Verify absolute paths are correct
3. Quit Cursor completely (Cmd+Q, not just close)
4. Restart Cursor

### Issue 4: Permission denied errors

**Cause:** Toolbox binary or wrapper script not executable

**Solution:**
```bash
chmod +x toolbox
chmod +x toolbox-wrapper.sh
xattr -cr toolbox  # Remove macOS quarantine
```

### Issue 5: Service account permissions

**Cause:** Service account lacks BigQuery permissions

**Required Roles:**
- `roles/bigquery.dataViewer` - Read data
- `roles/bigquery.jobUser` - Run queries
- `roles/bigquery.user` - General BigQuery access

## 🔐 Security Best Practices

1. **Never commit service account JSON files** to version control
2. **Use .gitignore** to exclude credentials
3. **Rotate credentials** periodically
4. **Use project-specific service accounts** with minimal required permissions
5. **Review service account activity** regularly in Google Cloud Console

## 📊 Multiple Projects Setup

You can have multiple BigQuery MCP servers for different projects:

```json
{
  "mcpServers": {
    "bigquery-project1": {
      "command": "/bin/bash",
      "args": ["/path/to/project1/BQ MCP/toolbox-wrapper.sh"],
      "env": {
        "BIGQUERY_PROJECT": "project1-id",
        "GOOGLE_APPLICATION_CREDENTIALS": "/path/to/project1/BQ MCP/credentials.json"
      }
    },
    "bigquery-project2": {
      "command": "/bin/bash",
      "args": ["/path/to/project2/BQ MCP/toolbox-wrapper.sh"],
      "env": {
        "BIGQUERY_PROJECT": "project2-id",
        "GOOGLE_APPLICATION_CREDENTIALS": "/path/to/project2/BQ MCP/credentials.json"
      }
    }
  }
}
```

Each project gets its own MCP server with a unique name.

## 🚀 Quick Reference Commands

```bash
# Verify toolbox version
./toolbox --version

# Check if toolbox is running
ps aux | grep toolbox

# Kill all toolbox processes
pkill -9 -f toolbox

# Test MCP connection manually
echo '{"jsonrpc":"2.0","id":1,"method":"initialize"}' | ./toolbox --prebuilt bigquery --stdio

# View real-time logs
tail -f toolbox-mcp.log

# Extract project ID from JSON
grep '"project_id"' your-credentials.json
```

## 📚 Additional Resources

- [Google Cloud BigQuery Documentation](https://cloud.google.com/bigquery/docs)
- [Google Cloud Toolbox MCP Guide](https://cloud.google.com/bigquery/docs/pre-built-tools-with-mcp-toolbox)
- [Model Context Protocol Specification](https://modelcontextprotocol.io/)
- [Cursor MCP Documentation](https://docs.cursor.com/context/mcp)

## ✅ Setup Checklist

- [ ] Created `BQ MCP` folder in project directory
- [ ] Copied/downloaded toolbox binary (86MB)
- [ ] Made toolbox executable and removed quarantine attributes
- [ ] Placed service account JSON file in `BQ MCP` folder
- [ ] Created and configured `toolbox-wrapper.sh`
- [ ] Made wrapper script executable
- [ ] Created `.gitignore` to exclude credentials
- [ ] Updated `~/.cursor/mcp.json` with new server entry
- [ ] Created helper scripts (restart-mcp.sh, setup-mcp.sh)
- [ ] Killed any existing toolbox processes
- [ ] Completely quit and restarted Cursor
- [ ] Verified MCP server shows as connected
- [ ] Tested with a sample BigQuery query

---

**Last Updated:** December 2024  
**Toolbox Version:** 0.7.0  
**Tested On:** macOS (ARM64), Cursor IDE

