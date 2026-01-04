#!/bin/bash

# Script to clean up toolbox processes and prepare for Cursor restart
# Run this if you encounter "address already in use" or JSON parsing errors

echo "🧹 Cleaning up MCP BigQuery Toolbox processes..."
echo ""

# Kill any running toolbox processes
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
echo "1. Quit Cursor completely (Cmd+Q, not just close window)"
echo "2. Wait 2-3 seconds"
echo "3. Restart Cursor"
echo ""
echo "The bigquery-tynor MCP server should now connect properly."

