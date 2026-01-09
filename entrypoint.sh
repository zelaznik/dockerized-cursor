#!/bin/bash
set -e

# Cursor CLI uses different configuration structure than Claude Code
# Global config: ~/.cursor/cli-config.json
# Project config: <project>/.cursor/cli.json
# MCP config: <project>/.cursor/mcp.json
# Chat history: SQLite databases in ~/.cursor (or subdirectories)

CURSOR_DIR="/home/ubuntu/.cursor"

# Create .cursor directory if it doesn't exist
mkdir -p "${CURSOR_DIR}"

# Initialize global cli-config.json if it doesn't exist
if [ ! -f "${CURSOR_DIR}/cli-config.json" ]; then
  echo '{}' > "${CURSOR_DIR}/cli-config.json"
fi

# Ensure proper permissions
chmod 644 "${CURSOR_DIR}/cli-config.json" 2>/dev/null || true

# Create directory structure for cursor-cli data storage
# This includes potential subdirectories for chat history, cache, etc.
mkdir -p "${CURSOR_DIR}/cache" 2>/dev/null || true
mkdir -p "${CURSOR_DIR}/logs" 2>/dev/null || true

# Handle legacy .cursor.json if it exists (from Claude Code setup)
# We'll preserve it but cursor-cli won't use it
if [ -f "${CURSOR_DIR}/config.json" ] && [ ! -f "${CURSOR_DIR}/cli-config.json" ]; then
  # If we have old config.json but no cli-config.json, we could migrate
  # For now, we'll just ensure cli-config.json exists separately
  echo '{}' > "${CURSOR_DIR}/cli-config.json"
fi

# Project-level .cursor directory will be created by cursor-cli as needed
# It's handled via the bind mount in dockerized-cursor-container script

exec "$@"
