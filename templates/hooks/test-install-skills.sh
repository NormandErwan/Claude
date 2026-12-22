#!/bin/bash
# Offline tests for install-skills.sh. A fake npx stands in for the skills CLI:
# it restores each entry of the lock in its cwd, and fails on those named bad*.
set -uo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/install-skills.sh"
pass=0 fail=0
check() { # <name> <condition...>
  local name=$1
  shift
  if "$@"; then echo "ok   $name"; pass=$((pass + 1)); else echo "FAIL $name"; fail=$((fail + 1)); fi
}

T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
mkdir -p "$T/repo/templates/hooks" "$T/repo/skills/fork" "$T/bin" "$T/proj"
cp "$SRC" "$T/repo/templates/hooks/"
echo native >"$T/repo/skills/fork/SKILL.md"
cat >"$T/bin/npx" <<'SH'
#!/bin/bash
echo "$*" >"$NPX_ARGS"
names=$(jq -er '.skills | to_entries[] | "\(.key) \(.value.commit)"' skills-lock.json) || { echo "Error: invalid lock"; exit 1; }
rc=0
while read -r name commit; do
  case "$name" in bad*) printf '\033[31mx  Failed to restore %s: hash differs\033[0m\n' "$name"; rc=1; continue ;; esac
  mkdir -p ".claude/skills/$name" && echo "$commit" >".claude/skills/$name/SKILL.md"
done <<<"$names"
exit $rc
SH
chmod +x "$T/bin/npx"

lock() { # <dir> <name>=<commit>...
  local dir=$1
  shift
  printf '%s\n' "$@" | jq -Rn '{version: 2, skills: ([inputs | split("=") | {(.[0]): {commit: .[1]}}] | add)}' >"$dir/skills-lock.json"
}
run() { # [consumer dir]
  PATH="$T/bin:$PATH" NPX_ARGS="$T/args" CLAUDE_PROJECT_DIR="${1:-}" \
    bash "$T/repo/templates/hooks/install-skills.sh" "$T/claude" >"$T/out" 2>&1
}
has() { [ "$(cat "$T/claude/skills/$1/SKILL.md" 2>/dev/null)" = "$2" ]; }

lock "$T/repo" core=c1 fork=c1
run
check "locked skill installed" has core c1
check "this repo's fork wins over a locked skill" has fork native
check "count reported, a shared name counted once" grep -q "^Skills: 2 installed" "$T/out"
check "CLI at an exact version, lock never rewritten" \
  grep -qE '^-y skills@[0-9]+\.[0-9]+\.[0-9]+ install .*--frozen-lockfile' "$T/args"

lock "$T/proj" extra=p1 core=p1
run "$T/proj"
check "consumer's lock adds a skill" has extra p1
check "consumer's lock wins over the core" has core p1
run "$T/repo"
check "skill no longer locked is removed" test ! -e "$T/claude/skills/extra"

# A failure keeps the copies of the last session.
touch "$T/claude/skills/core/removed-upstream"
mkdir -p "$T/claude/skills/bad" "$T/outside" && echo old >"$T/claude/skills/bad/SKILL.md"
ln -s "$T/outside" "$T/claude/skills/good"
lock "$T/repo" core=c2 bad=c2 good=c2
run
check "partial failure: the others are updated" has core c2
check "partial failure: failed skill keeps its last copy" has bad old
check "partial failure: cause reported, without escapes" grep -q "^x  Failed to restore bad: hash differs" "$T/out"
check "partial failure: agent told to read the locked commit" grep -q "check out its commit in skills-lock.json" "$T/out"
check "file removed upstream is removed" test ! -e "$T/claude/skills/core/removed-upstream"
check "symlinked skill replaced, its target untouched" test ! -e "$T/outside/SKILL.md" -a ! -L "$T/claude/skills/good"

for state in invalid missing; do
  if [ $state = invalid ]; then echo '{' >"$T/repo/skills-lock.json"; else rm "$T/repo/skills-lock.json"; fi
  run
  check "$state lock: reported" grep -q "failed to install" "$T/out"
  check "$state lock: last copies kept" has core c2
done

echo "pass=$pass fail=$fail"
[ "$fail" -eq 0 ]
