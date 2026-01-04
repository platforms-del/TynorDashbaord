# 🚀 Quick Setup Prompt for Airbyte MCP

Copy and paste this prompt to set up Airbyte MCP for any new project.

---

## Simple One-Line Prompt

```
Set up Airbyte MCP (fast-pyairbyte) for my project. Create configuration files in folder [PROJECT_FOLDER]/3 AIRBYTE and update ~/.cursor/mcp.json with the fast-pyairbyte server configuration.
```

---

## Detailed Setup Prompt

```
I need to set up Airbyte MCP integration for a new project using fast-pyairbyte.

PROJECT DETAILS:
- Project Name: [YOUR_PROJECT_NAME]
- Project Folder: [PATH_TO_PROJECT_FOLDER]
- OpenAI API Key: [YOUR_OPENAI_API_KEY or "will provide separately"]

REQUIREMENTS:
1. Create "3 AIRBYTE" subfolder in the project directory
2. Create mcp-config.json with fast-pyairbyte server configuration
3. Create README.md with setup instructions and documentation
4. Create QUICK-SETUP-PROMPT.md for future project setups
5. Create COPY-THIS-PROMPT.txt for simple copy-paste prompts
6. Update ~/.cursor/mcp.json with new MCP server entry named "fast-pyairbyte"
7. Include OpenAI API key placeholder in configuration
8. Add security notes about API key management
9. Include troubleshooting section
10. Add example usage prompts

CONFIGURATION:
- Use npx fast-pyairbyte (no local installation needed)
- Server name: "fast-pyairbyte"
- Required environment variable: OPENAI_API_KEY
- Use absolute paths in ~/.cursor/mcp.json if needed

After setup, provide instructions to:
1. Add OpenAI API key to configuration
2. Completely quit Cursor (Cmd+Q)
3. Restart Cursor
4. Verify MCP server connection
5. Test with a simple pipeline generation prompt

Use the working Tynor setup as reference template.
```

---

## Even Simpler Version

```
Set up Airbyte MCP for this project using the same approach as the Tynor setup. Project folder: [PATH_TO_PROJECT_FOLDER]
```

---

## Example Usage

### Example 1: New Data Pipeline Project
```
Set up Airbyte MCP (fast-pyairbyte) for my project. Create configuration files in folder ~/Projects/DataPipeline/3 AIRBYTE and update ~/.cursor/mcp.json with the fast-pyairbyte server configuration.
```

### Example 2: ETL Project
```
I need to set up Airbyte MCP integration for a new project using fast-pyairbyte.

PROJECT DETAILS:
- Project Name: ETLPipeline
- Project Folder: ~/Work/ETLPipeline
- OpenAI API Key: sk-... (will add manually)

REQUIREMENTS:
[Copy the full detailed requirements from above]
```

### Example 3: With Minimal Details
```
@Tynor/3 AIRBYTE - Set up Airbyte MCP for this project using the same approach. Project folder: ~/Projects/NewProject
```

---

## 📝 Quick Checklist for Manual Setup

Use this checklist if setting up manually:

```
PROJECT: ___________________
OPENAI API KEY: ___________________

STEPS:
[ ] Created 3 AIRBYTE folder
[ ] Created mcp-config.json with fast-pyairbyte configuration
[ ] Created README.md with documentation
[ ] Created QUICK-SETUP-PROMPT.md
[ ] Created COPY-THIS-PROMPT.txt
[ ] Updated ~/.cursor/mcp.json with fast-pyairbyte server
[ ] Added OpenAI API key to configuration
[ ] Verified JSON syntax is valid
[ ] Quit Cursor completely (Cmd+Q)
[ ] Restarted Cursor
[ ] Verified MCP server shows as connected
[ ] Tested with sample pipeline generation prompt
```

---

## 🔧 After Setup Verification

Run these commands to verify setup:

```bash
# Navigate to project
cd [PROJECT_FOLDER]/3\ AIRBYTE

# Check files exist
ls -lh mcp-config.json
ls -lh README.md
ls -lh QUICK-SETUP-PROMPT.md
ls -lh COPY-THIS-PROMPT.txt

# Verify npx is available
which npx
npx --version

# Check MCP config
grep -A 5 "fast-pyairbyte" ~/.cursor/mcp.json

# Test npx fast-pyairbyte (will need API key)
# OPENAI_API_KEY=your-key npx fast-pyairbyte

# Ready to restart Cursor
echo "Ready! Now add your OpenAI API key, quit Cursor (Cmd+Q) and restart."
```

---

## 💡 Tips

1. **Keep API keys secure:** Never commit API keys to version control
2. **Use consistent naming:** `fast-pyairbyte` for server name
3. **Test immediately** after setup to catch issues early
4. **Document project-specific details** in the project's README
5. **Monitor OpenAI API usage** to avoid unexpected charges
6. **Pipeline generation takes 60-90 seconds** - this is normal

---

## 🔐 Security Reminders

- ✅ Use environment variables for API keys when possible
- ✅ Add `.env` files to `.gitignore`
- ✅ Never commit API keys to version control
- ✅ Rotate API keys periodically
- ✅ Monitor API usage and set up billing alerts

---

**Template Version:** 1.0  
**Last Updated:** January 2025  
**Compatible With:** Cursor IDE, Cline, Claude Desktop, Warp, and all MCP-compatible tools  
**MCP Server:** fast-pyairbyte (via npx)

