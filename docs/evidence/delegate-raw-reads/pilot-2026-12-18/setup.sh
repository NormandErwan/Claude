#!/bin/bash
# Build work dir: main snapshot (baseline CLAUDE.md + hooks) and a template workspace.
# usage: PILOT_DIR=<dir> setup.sh
set -euo pipefail
S=${PILOT_DIR:?}; ROOT=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
rm -rf "$S/repo" "$S/template"; mkdir -p "$S/repo" "$S/template/.claude"
git -C "$ROOT" archive main | tar -x -C "$S/repo"
cp "$S/repo/CLAUDE.md" "$S/template/.claude/CLAUDE.md"
cat > "$S/template/.claude/settings.json" <<JSON
{"hooks":{"SessionStart":[{"hooks":[{"type":"command","command":"bash $S/repo/templates/hooks/install-skills.sh \$CLAUDE_PROJECT_DIR/.claude"}]}]}}
JSON
echo "# fixture workspace" > "$S/template/README.md"
