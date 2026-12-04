#!/bin/sh
# Delegate a LaTeX writing brief from Claude Code to Codex with on-demand context.
#
#   codex-write.sh <paper-dir> <action> <brief-file> [edit|draft] [output-file]
#
# draft (default): read-only sandbox, Codex returns text in <output-file>.
# edit: Codex edits files inside <paper-dir> only; no git, no network.
# The writer profile (~/.codex/writer.config.toml) loads no plugins, MCP servers,
# memories or project AGENTS.md, so Codex reads only what the preamble names.
set -eu
WS=/Users/agnidatta/Drive/Repositories
MCP="$WS/Tools/LaTeX/csLaTeXMCP"
paper=$(cd "$1" && pwd); action=$2; brief=$3; mode=${4:-draft}
out=${5:-$(mktemp -t codex-write).txt}
case "$paper" in
  *Private-Coin*|*6abe71332b7182baf89af92e*) echo "protected project: refused" >&2; exit 2;;
esac
[ "$mode" = edit ] && sandbox=workspace-write || sandbox=read-only

preamble="You draft LaTeX prose for the author's theory paper in $paper.
Context loads on demand. The brief at the end replaces the workspace startup procedure,
so do not open AGENTS.md, CLAUDE.md, skill files or docs, and read only the files and
line ranges that the brief names, plus the macros you need from macros.tex.
1. Load the writing rules once: python3 -B $MCP/scripts/guidance.py context --action $action --detail cards
   Expand a card only when you need its full text: add --expand <rule-id>.
2. Write plain, standard mathematical English: no metaphors, no personification.
   Never change a mathematical claim, label, citation or macro definition.
3. Run no git command, and never touch shared macro blocks, packages or .bib files.
4. Mode: $mode. In draft mode, edit nothing and output only the LaTeX text.
   In edit mode, edit only the files the brief names, then run
   python3 -B $MCP/scripts/action-checks.py $action --project $paper --entry main.tex
   and fix real findings in the lines you changed. Finish with a two-line summary."

printf '%s\n\nBRIEF:\n%s\n' "$preamble" "$(cat "$brief")" |
  codex exec -p writer --ephemeral --skip-git-repo-check --sandbox "$sandbox" \
    -C "$paper" -o "$out" - >"$out.log" 2>&1
echo "output: $out"
grep -A1 'tokens used' "$out.log" | tail -1 | sed 's/^/tokens: /'
