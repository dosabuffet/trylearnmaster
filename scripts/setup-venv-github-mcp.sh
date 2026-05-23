#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ACTIVATE="$ROOT/venv/bin/activate"
MARKER="# >>> github-mcp >>>"

if [ ! -f "$ACTIVATE" ]; then
  echo "Run: python3 -m venv venv" >&2
  exit 1
fi

if ! grep -qF "$MARKER" "$ACTIVATE"; then
  cat >>"$ACTIVATE" <<'EOF'

# >>> github-mcp >>>  (Cursor MCP: GITHUB_MCP_TOKEN from venv/.github_mcp_token)
if [ -n "${VIRTUAL_ENV:-}" ] && [ -f "${VIRTUAL_ENV}/../scripts/github-mcp-activate.sh" ]; then
  # shellcheck source=/dev/null
  . "${VIRTUAL_ENV}/../scripts/github-mcp-activate.sh"
fi
# <<< github-mcp <<<
EOF
  echo "Added github-mcp hook to venv/bin/activate"
else
  echo "activate hook already installed"
fi

# Patch deactivate to restore previous token
ACTIVATE="$ACTIVATE" python3 <<'PY'
import os
from pathlib import Path

activate = Path(os.environ["ACTIVATE"])
text = activate.read_text()
if "_GITHUB_MCP_FROM_VENV" in text.split("deactivate () {", 1)[0]:
    pass  # only check deactivate body
if "    if [ -n \"\${_GITHUB_MCP_FROM_VENV:-}\" ]; then" in text:
    print("deactivate cleanup already present")
else:
    old = """    if [ -n "${_OLD_VIRTUAL_PS1:-}" ] ; then
        PS1="${_OLD_VIRTUAL_PS1:-}"
        export PS1
        unset _OLD_VIRTUAL_PS1
    fi

    unset VIRTUAL_ENV"""
    new = """    if [ -n "${_OLD_VIRTUAL_PS1:-}" ] ; then
        PS1="${_OLD_VIRTUAL_PS1:-}"
        export PS1
        unset _OLD_VIRTUAL_PS1
    fi

    if [ -n "${_GITHUB_MCP_FROM_VENV:-}" ]; then
        if [ -n "${_OLD_GITHUB_MCP_TOKEN+x}" ]; then
            export GITHUB_MCP_TOKEN="${_OLD_GITHUB_MCP_TOKEN}"
        else
            unset GITHUB_MCP_TOKEN
        fi
        unset _GITHUB_MCP_FROM_VENV _OLD_GITHUB_MCP_TOKEN
    fi

    unset VIRTUAL_ENV"""
    if old not in text:
        raise SystemExit("Could not patch deactivate(); venv layout may have changed")
    activate.write_text(text.replace(old, new, 1))
    print("Patched deactivate() to clear GITHUB_MCP_TOKEN")
PY
