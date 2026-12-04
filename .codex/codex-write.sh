#!/bin/sh
# Shell adapter for the canonical Codex delegation helper in csLaTeXMCP.
#
#   codex-write.sh <paper-dir> <action> <brief-file> [draft|edit] [file ...]
#
# Prefer the `delegate_writing` tool of the cs-latex MCP; this adapter serves
# shells without the MCP. The helper uses the lean writer profile of this folder.
set -eu
MCP=/Users/agnidatta/Drive/Repositories/Tools/LaTeX/csLaTeXMCP
paper=$1; action=$2; brief=$3; mode=${4:-draft}
[ $# -ge 4 ] && shift 4 || shift $#
exec "$MCP/.venv/bin/python" -B "$MCP/scripts/codex_delegate.py" \
  --project "$paper" --action "$action" --brief-file "$brief" --mode "$mode" --files "$@"
