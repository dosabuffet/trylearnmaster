#!/usr/bin/env bash
# Open Cursor with GITHUB_MCP_TOKEN from the activated venv (dosabuffet MCP).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [ ! -f "$ROOT/venv/.github_mcp_token" ]; then
  echo "Missing $ROOT/venv/.github_mcp_token" >&2
  echo "Copy venv/.github_mcp_token.example and paste your PAT on one line." >&2
  exit 1
fi

# Load PAT from venv (same file activate uses)
export GITHUB_MCP_TOKEN="$(
  grep -v '^[[:space:]]*#' "$ROOT/venv/.github_mcp_token" | head -n1 | tr -d '[:space:]'
)"

if [ -z "${GITHUB_MCP_TOKEN:-}" ]; then
  echo "GITHUB_MCP_TOKEN is empty — check venv/.github_mcp_token" >&2
  exit 1
fi

# shellcheck source=/dev/null
source "$ROOT/venv/bin/activate"

if command -v cursor >/dev/null 2>&1; then
  exec cursor "$ROOT"
elif [ -d "/Applications/Cursor.app" ]; then
  exec open -a Cursor "$ROOT"
else
  echo "Cursor CLI not found. Install 'cursor' command from Cursor → Command Palette → Shell Command." >&2
  exit 1
fi
