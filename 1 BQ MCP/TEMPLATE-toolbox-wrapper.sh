#!/bin/bash

# Wrapper script for toolbox MCP server - TEMPLATE
# REPLACE THE FOLLOWING VALUES:
# - YOUR_PROJECT_ID: Your GCP project ID
# - YOUR_CREDENTIALS_FILE.json: Your service account JSON filename

TOOLBOX_DIR="$(dirname "$0")"

# Set BigQuery project ID
# Priority: 1. Environment variable, 2. Service account JSON, 3. Default
if [ -z "$BIGQUERY_PROJECT" ]; then
  # Try to extract from service account JSON if available
  if [ -f "$TOOLBOX_DIR/YOUR_CREDENTIALS_FILE.json" ]; then
    BIGQUERY_PROJECT=$(grep -o '"project_id"[[:space:]]*:[[:space:]]*"[^"]*"' "$TOOLBOX_DIR/YOUR_CREDENTIALS_FILE.json" | cut -d'"' -f4)
  fi
  # Fallback to default - REPLACE WITH YOUR PROJECT ID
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

