# Airbyte MCP Setup - Tynor Project

This directory contains the Airbyte MCP (Model Context Protocol) configuration for the Tynor project using `fast-pyairbyte`.

## 📚 Documentation

- **[QUICK-SETUP-PROMPT.md](QUICK-SETUP-PROMPT.md)** - Copy-paste prompts for quick setup of new projects
- **[COPY-THIS-PROMPT.txt](COPY-THIS-PROMPT.txt)** - Simple one-line setup prompt
- **README.md** (this file) - Tynor project-specific information

## Overview

The Airbyte MCP server (`fast-pyairbyte`) allows you to generate entire data pipelines with a single prompt using PyAirbyte. It uses OpenAI and a Vector store to interpret prompts and create Python code using PyAirbyte with context from the entire Airbyte Connector Registry for source and destination configuration parameters.

## Configuration Details

- **Command:** `npx fast-pyairbyte`
- **Package:** Installed via npx (no local installation needed)
- **Required:** OpenAI API key for natural language search
- **Capabilities:** 
  - Generate data pipelines using PyAirbyte
  - Automatic connector configuration from Airbyte Connector Registry
  - Natural language to Python code generation
  - Context-aware pipeline creation

## Files in This Directory

- `mcp-config.json` - Reference configuration for Airbyte MCP server
- `README.md` - This file
- `QUICK-SETUP-PROMPT.md` - Detailed setup prompts for new projects
- `COPY-THIS-PROMPT.txt` - Simple copy-paste prompt

## Setup Instructions

### Step 1: Get Your OpenAI API Key

1. Go to https://platform.openai.com/api-keys
2. Sign in or create an account
3. Create a new API key
4. Copy the key (you won't be able to see it again)

### Step 2: Configure in Cursor

1. **Open Cursor Settings:**
   - Press `Cmd+,` (Mac) or `Ctrl+,` (Windows/Linux)
   - Or go to: Cursor → Settings → Features → Model Context Protocol

2. **Add Airbyte MCP Server:**
   - Click "Add MCP Server" or edit the MCP servers configuration
   - Use the following configuration (also available in `mcp-config.json`):

   ```json
   {
     "mcpServers": {
       "fast-pyairbyte": {
         "command": "npx",
         "args": ["fast-pyairbyte"],
         "env": {
           "OPENAI_API_KEY": "your-openai-api-key-here"
         }
       }
     }
   }
   ```

   **Important:**
   - Replace `"your-openai-api-key-here"` with your actual OpenAI API key
   - The OpenAI API key is required for the natural language search functionality
   - Keep your API key secure and never commit it to version control

3. **Restart Cursor:**
   - Completely quit Cursor (`Cmd+Q` on Mac, not just close the window)
   - Wait 2-3 seconds
   - Restart Cursor

4. **Verify Connection:**
   - Open MCP settings in Cursor
   - Check that `fast-pyairbyte` shows as connected
   - You should see Airbyte MCP tools available

## Usage

Once configured, you can use the Airbyte MCP server to:

### Generate Data Pipelines

Simply describe what you want in natural language:

```
Create a pipeline to extract data from PostgreSQL and load it into BigQuery
```

```
Set up a data pipeline from Salesforce to Snowflake with incremental sync
```

### Available Capabilities

- **Generate PyAirbyte code** for data extraction and loading
- **Configure Airbyte connectors** automatically using the connector registry
- **Create complete pipeline scripts** with proper error handling
- **Handle source and destination configuration** with context-aware parameter selection

### Performance Notes

- Pipeline generation typically takes **60-90 seconds**
- The majority of time is spent on vector search operations
- Future releases may optimize this performance

## Supported IDEs and Tools

The `fast-pyairbyte` MCP server works with any tool that supports MCP:

- ✅ **Cursor** - Full support
- ✅ **Cline** - Full support
- ✅ **Claude Desktop** - Full support
- ✅ **Claude Code** - Full support (via CLI)
- ✅ **Warp** - Full support
- ✅ **Any MCP-compatible tool**

## Security Notes

- **OpenAI API Key:** Keep your API key secure
- **Never commit API keys** to version control
- **Use environment variables** or secure credential storage when possible
- **Rotate API keys** periodically as per security best practices
- **Monitor API usage** to avoid unexpected charges

## Troubleshooting

### MCP Server Not Connecting

1. **Verify npx is installed:**
   ```bash
   which npx
   npx --version
   ```

2. **Test fast-pyairbyte manually:**
   ```bash
   OPENAI_API_KEY=your-key-here npx fast-pyairbyte
   ```

3. **Check Cursor MCP logs:**
   - Open Cursor settings
   - View MCP server logs
   - Look for connection errors or API key issues

4. **Verify API Key:**
   - Ensure the API key is correct
   - Check that the API key has not expired
   - Verify the API key has necessary permissions

5. **Restart Cursor:**
   - Completely quit Cursor (Cmd+Q)
   - Restart Cursor
   - Check MCP server status again

### Pipeline Generation Fails

1. **Check OpenAI API Status:**
   - Visit https://status.openai.com
   - Ensure API services are operational

2. **Verify API Key Permissions:**
   - Ensure your API key has access to the required models
   - Check API usage limits

3. **Review Error Messages:**
   - Check Cursor's MCP logs for detailed error messages
   - Look for specific connector or configuration errors

### Slow Pipeline Generation

- Pipeline generation takes 60-90 seconds (normal behavior)
- The delay is primarily due to vector search operations
- This is expected and may be optimized in future releases

## Current Status

✅ **Configuration Complete**
- MCP server `fast-pyairbyte` configuration added to `mcp-config.json`
- Uses npx package (no local installation required)
- **⚠️ Action Required:** Add your OpenAI API key to the configuration

🔄 **Next Action Required**

1. **Add OpenAI API Key:**
   - Get your API key from https://platform.openai.com/api-keys
   - Update the configuration in Cursor settings
   - Replace `"your-openai-api-key-here"` with your actual key

2. **Quit Cursor Completely:**
   - Press `Cmd+Q` (Mac) to fully quit Cursor
   - Do NOT just close the window - must fully quit the app

3. **Restart Cursor**

4. **Verify MCP Server:**
   - Open MCP settings in Cursor
   - Check that `fast-pyairbyte` shows as connected
   - Test with a simple pipeline generation prompt

## Additional Resources

- **Airbyte Documentation:** https://docs.airbyte.com
- **PyAirbyte Documentation:** https://pyairbyte.readthedocs.io
- **Airbyte Connector Registry:** https://docs.airbyte.com/integrations
- **MCP Specification:** https://modelcontextprotocol.io
- **fast-pyairbyte Source:** https://github.com/airbytehq/fast-pyairbyte (if available)

## Example Prompts

### Simple Pipeline
```
Create a pipeline to sync data from MySQL to PostgreSQL
```

### Complex Pipeline
```
Set up an incremental sync pipeline from Shopify to BigQuery. 
Use the orders and customers streams, sync daily, and handle schema changes.
```

### Multi-Source Pipeline
```
Create pipelines to extract data from:
1. PostgreSQL database (sales data)
2. REST API (marketing data)
3. CSV files (legacy data)

Load all into a single BigQuery dataset with proper table naming.
```

---

**Last Updated:** January 2025  
**MCP Server:** fast-pyairbyte  
**Package Manager:** npx  
**Required:** OpenAI API Key

