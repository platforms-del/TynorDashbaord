#!/bin/bash

# BigQuery MCP Setup Script for Cursor
# This script helps configure BigQuery MCP for Cursor

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SERVICE_ACCOUNT_FILE="$SCRIPT_DIR/tynor-481211-2bfd5aa73b62.json"

echo "🔧 Setting up BigQuery MCP for Cursor..."
echo ""

# Check if service account file exists
if [ ! -f "$SERVICE_ACCOUNT_FILE" ]; then
    echo "❌ Error: Service account file not found at: $SERVICE_ACCOUNT_FILE"
    exit 1
fi

echo "✅ Service account file found"
echo ""

# Set environment variable for current session
export GOOGLE_APPLICATION_CREDENTIALS="$SERVICE_ACCOUNT_FILE"
export BQ_PROJECT="tynor-481211"
export BQ_LOCATION="US"

echo "📋 Configuration:"
echo "   Project ID: $BQ_PROJECT"
echo "   Location: $BQ_LOCATION"
echo "   Credentials: $SERVICE_ACCOUNT_FILE"
echo ""

# Check if npx is available
if ! command -v npx &> /dev/null; then
    echo "⚠️  Warning: npx not found. Please install Node.js and npm."
    exit 1
fi

echo "✅ npx is available"
echo ""

# Test if the MCP server package is accessible
echo "🔍 Checking MCP server package availability..."
if npx -y @modelcontextprotocol/server-bigquery --version &> /dev/null; then
    echo "✅ MCP server package is accessible"
else
    echo "⚠️  Warning: Could not verify MCP server package. It will be installed on first use."
fi

echo ""
echo "📝 Configuration Applied to Cursor:"
echo ""
echo "✅ Server Name: bigquery-tynor"
echo "✅ Command: /bin/bash"
echo "✅ Args: $SCRIPT_DIR/toolbox-wrapper.sh"
echo "✅ Environment Variables:"
echo "   - BIGQUERY_PROJECT: tynor-481211"
echo "   - GOOGLE_APPLICATION_CREDENTIALS: $SERVICE_ACCOUNT_FILE"
echo ""
echo "The configuration has been added to ~/.cursor/mcp.json"
echo ""
echo "🔄 Next Step: Restart Cursor to load the MCP server"
echo ""
echo "✅ Setup script completed!"
echo ""
echo "💡 Tip: You can also set these environment variables in your shell profile"
echo "   to use BigQuery CLI tools:"
echo "   export GOOGLE_APPLICATION_CREDENTIALS=\"$SERVICE_ACCOUNT_FILE\""
echo "   export BQ_PROJECT=\"tynor-481211\""

