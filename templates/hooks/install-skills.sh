#!/bin/bash
# SessionStart hook: install skills into <claude-dir>/skills before the Skill
# roster freezes. Sources, the later one winning on a shared name:
#   1. this repo's skills-lock.json: the core every consumer gets
#   2. the consumer's own $CLAUDE_PROJECT_DIR/skills-lock.json, if any
#   3. this repo's skills/ (native skills and forks)
# The skills CLI restores a lock at its exact commits and content hashes, or
# fails: never a newer version. Updating a lock: SKILLS.md, Locked skills.
#
# $1 - .claude directory to install into
#
# Prints a status line; SessionStart stdout goes to the session context.
# No `set -e`: a blocked install must degrade the session, not abort startup.
set -uo pipefail

TARGET="${1:?usage: install-skills.sh <claude-dir>}/skills"
REPO_DIR=$(cd "$(dirname "$0")/../.." && pwd)
# Exact version: a bare `skills` would run whatever was published last.
SKILLS_CLI=skills@1.12.2

STAGING=$(mktemp -d)
trap 'rm -rf "$STAGING"' EXIT
# No `timeout` on stock macOS: run uncapped there.
CAP=()
command -v timeout >/dev/null 2>&1 && CAP=(timeout 45)

failed=
restore() { # <lock file> <staging name>
  local dir="$STAGING/$2" log="$STAGING/$2.log"
  mkdir "$dir"
  (cp "$1" "$dir/skills-lock.json" && cd "$dir" &&
    ${CAP[@]+"${CAP[@]}"} npx -y "$SKILLS_CLI" install --frozen-lockfile --copy -a claude-code) \
    </dev/null >"$log" 2>&1
  local rc=$?
  # A lock without skills exits 0.
  [ $rc = 0 ] && [ -d "$dir/.claude/skills" ] && return
  failed=1
  echo "$1: some or all skills failed to install (exit $rc)."
  # Strip the spinner's escapes and redraws, keep the lines that name a cause.
  sed 's/\x1b\[[0-9;?]*[a-zA-Z]//g; s/\r/\n/g' "$log" | grep -aiE 'fail|error|cannot|not ' | cut -c1-500 | head -5
}

restore "$REPO_DIR/skills-lock.json" 1-core
CONSUMER="${CLAUDE_PROJECT_DIR:-$REPO_DIR}/skills-lock.json"
[ -f "$CONSUMER" ] && ! [ "$CONSUMER" -ef "$REPO_DIR/skills-lock.json" ] && restore "$CONSUMER" 2-consumer

# After a failure, last session's copies stay: an older skill beats a missing one.
[ -n "$failed" ] || rm -rf "$TARGET"
mkdir -p "$TARGET"
for skill in "$STAGING"/*/.claude/skills/*/ "$REPO_DIR"/skills/*/; do
  [ -d "$skill" ] || continue
  name=$(basename "$skill")
  # Removed first: cp would merge into an old copy, or write through a symlink.
  rm -rf "${TARGET:?}/$name" && cp -r "${skill%/}" "$TARGET/$name" && echo "$name"
done | sort -u >"$STAGING/installed"
echo "Skills: $(wc -l <"$STAGING/installed" | tr -d ' ') installed."
[ -z "$failed" ] || echo "To read a skill that failed (CLAUDE.md Bootstrap 3): in the clone, check out its commit in skills-lock.json, never a newer one."
