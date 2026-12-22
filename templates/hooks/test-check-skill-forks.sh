#!/bin/bash
# Offline tests for check-skill-forks.sh on pinned repos (skills-lock.json).
# Upstream and origin are local repos.
set -uo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/check-skill-forks.sh"
pass=0 fail=0
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t

U="$T/up/example/pack.git"
git init -q "$U" && git -C "$U" config uploadpack.allowFilter true
release() { # <path changed> [tag]
  mkdir -p "$U/$(dirname "$1")" && echo "$RANDOM$RANDOM" >>"$U/$1"
  git -C "$U" add . && git -C "$U" commit -qm "$1" && { [ -z "${2:-}" ] || git -C "$U" tag "$2"; }
}
release skills/one/SKILL.md 1.0.0

R="$T/root"
git init -q --bare "$T/origin" && git init -q "$R" && git -C "$R" remote add origin "$T/origin"
echo "# no fork" >"$R/SKILLS.md"
lock() { jq -n --arg c "$1" '{version: 2, skills: {one: {source: "example/pack",
  sourceType: "github", ref: "1.0.0", commit: $c, computedHash: "x", skillPath: "skills/one/SKILL.md"}}}' \
  >"$R/skills-lock.json"; }
FIRST=$(git -C "$U" rev-parse HEAD)
lock "$FIRST"

# expect <name> <pattern> [absent pattern] - runs the script, always exit 0
expect() {
  local out e
  out=$(SKILLS_GIT_BASE="${BASE:-file://$T/up}" bash "$SRC" "$R" 2>&1)
  e=$?
  if [ $e = 0 ] && grep -q "$2" <<<"$out" && { [ -z "${3:-}" ] || ! grep -q "$3" <<<"$out"; }; then
    echo "ok   $1"
    pass=$((pass + 1))
  else
    echo "FAIL $1 (exit $e): $out"
    fail=$((fail + 1))
  fi
}
current="Pinned skills: example/pack 1.0.0, no newer release to review"

expect "pinned at the latest release: silent" "$current"
release skills/one/SKILL.md
expect "commit without a release: silent" "$current"
lock "$(git -C "$U" rev-parse HEAD)"
expect "locked past the latest release: silent" "$current"
lock "$FIRST"
git -C "$U" tag 1.1.0-rc.1
expect "prerelease: silent" "$current"
git -C "$U" reset -q --hard 1.0.0
release skills/other/SKILL.md 1.0.1
expect "release that leaves the pinned skills alone: silent" "$current"
release skills/one/references/x.md 1.0.9
release README.md 1.0.10
expect "release changing a pinned skill: reported, latest by version order" \
  "example/pack 1.0.10 (pinned: 1.0.0) changes: one\." "no newer release"

git -C "$R" commit -q --allow-empty -m x && git -C "$R" push -q origin HEAD:refs/heads/chore/update-pack-1.0.10 2>/dev/null
expect "update branch already pushed: reported as reviewed" \
  "1.0.10.*already on branch chore/update-pack-1.0.10" "review it now"
git -C "$R" push -q origin :refs/heads/chore/update-pack-1.0.10 2>/dev/null

echo '| `example/pack` | 1.0.10 | 2026-01-01 | reason |' >>"$R/SKILLS.md"
expect "refused release: silent" "$current"
release skills/one/SKILL.md 1.0.11
expect "release after a refused one: reported" "example/pack 1.0.11 (pinned: 1.0.0) changes: one\."

release skills/one/SKILL.md v1.0.12
expect "tags change to a v prefix: reported" "example/pack v1.0.12 (pinned: 1.0.0) changes: one\."
git -C "$U" tag v1.0.2 1.0.0
release skills/one/SKILL.md 1.0.13
expect "older v tag does not hide a newer release" "example/pack 1.0.13 (pinned"

release skills/one/SKILL.md 1.1
expect "two-part tag: reported" "example/pack 1.1 (pinned"

# jq.exe writes CRLF.
mkdir "$T/crlf" && printf '#!/bin/bash\n"%s" "$@" | sed "s/\$/\\r/"\n' "$(command -v jq)" >"$T/crlf/jq" && chmod +x "$T/crlf/jq"
PATH="$T/crlf:$PATH" expect "jq with CRLF output: reported" "example/pack 1.1 (pinned: 1.0.0) changes: one\."

lock 0123456789012345678901234567890123456789
expect "locked commit unknown upstream: not reported as current" "locked commit 0123.* not found" "no newer release"
lock ""
expect "empty commit: not reported as current" "not found" "no newer release"
lock "$FIRST"
BASE="file://$T/nowhere" expect "network failure: not reported as current" \
  "example/pack: clone failed, not checked" "no newer release"
jq '.skills.two = {source: "example/two", skillPath: []}' "$R/skills-lock.json" >"$T/half" && cp "$T/half" "$R/skills-lock.json"
expect "lock with one malformed entry: reported" "skills-lock.json missing or unreadable"
echo '{' >"$R/skills-lock.json"
expect "unreadable lock: not reported as current" "skills-lock.json missing or unreadable" "no newer release"
rm "$R/skills-lock.json"
expect "missing lock: not reported as current" "skills-lock.json missing or unreadable" "no newer release"

echo "pass=$pass fail=$fail"
[ "$fail" -eq 0 ]
