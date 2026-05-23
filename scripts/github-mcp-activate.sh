# Sourced by venv/bin/activate — sets GITHUB_MCP_TOKEN for Cursor MCP (dosabuffet)
_token_file="${VIRTUAL_ENV}/.github_mcp_token"
if [ -f "$_token_file" ]; then
  _OLD_GITHUB_MCP_TOKEN="${GITHUB_MCP_TOKEN-}"
  export GITHUB_MCP_TOKEN="$(
    grep -v '^[[:space:]]*#' "$_token_file" | head -n1 | tr -d '[:space:]'
  )"
  export _GITHUB_MCP_FROM_VENV=1
fi
unset _token_file
