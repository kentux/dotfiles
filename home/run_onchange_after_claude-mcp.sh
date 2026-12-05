#!/bin/sh
# MCP génériques pour Claude Code (couche perso), enregistrés via la CLI
# plutôt qu'en éditant ~/.claude.json. Rejoué quand ce script change.
set -eu
command -v claude >/dev/null 2>&1 || exit 0

if command -v uvx >/dev/null 2>&1; then
  claude mcp remove --scope user fetch >/dev/null 2>&1 || true
  claude mcp add --scope user fetch -- uvx mcp-server-fetch >/dev/null
  echo "claude mcp : fetch (user)"
fi
