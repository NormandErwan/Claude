#!/bin/bash
# Offline tests for check-skill-forks.sh. Upstream and origin are local repos.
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
release skills/one/SKILL.md
release skills/two/SKILL.md 1.0.0
FIRST=$(git -C "$U" rev-parse HEAD)

R="$T/root"
git init -q --bare "$T/origin" && git init -q "$R" && git -C "$R" remote add origin "$T/origin"
echo "# no fork" >"$R/SKILLS.md"
lock() { # <ref> [commit]
  jq -n --arg r "$1" --arg c "${2:-$FIRST}" '{version: 2, skills: ({one: 1, two: 2} | with_entries(.value =
    {source: "example/pack", ref: $r, commit: $c, skillPath: "skills/\(.key)/SKILL.md"}))}' >"$R/skills-lock.json"
}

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
current="2 checked against upstream, all current"

lock 1.0.0
expect "locked at the latest release: silent" "$current"
release skills/one/SKILL.md
expect "locked at a release, new commit without one: silent" "$current"
lock "$FIRST"
expect "locked at a commit, new commit: only the changed skill" "^example/pack has new commits: one$"
lock 1.0.0
git -C "$U" tag 1.1.0-rc.1 && git -C "$U" tag other--v2.0.0
expect "prerelease, or another skill's tag: silent" "$current"
git -C "$U" reset -q --hard 1.0.0
release README.md 1.0.1
expect "release that leaves the locked skills alone: silent" "$current"
release skills/two/references/x.md 1.0.9
release skills/one/SKILL.md 1.0.10
expect "release: reported, latest by version order" "^example/pack 1.0.10 is out, 1.0.0 installed: one two$"

git -C "$R" commit -q --allow-empty -m x
git -C "$R" push -q origin HEAD:refs/heads/chore/update-pack-1.0.10
expect "update branch already sent: reported as reviewed" "1.0.10 is out.*already reviewed on branch chore/update-pack-1.0.10"
echo '| `example/pack` | 1.0.10 | 2026-01-01 | reason |' >>"$R/SKILLS.md"
expect "refused release: silent" "$current"
release skills/one/SKILL.md 1.0.11
expect "release after a refused one: reported" "1.0.11 is out, 1.0.0 installed: one two$"

git -C "$U" tag one--v0.1.0 1.0.0
lock one--v0.1.0
expect "per-skill tag at its latest version: silent" "$current"
git -C "$U" tag one--v0.2.0
expect "per-skill tag: compared with its own releases" "one--v0.2.0 is out, one--v0.1.0 installed: one two$"

lock 1.0.0
echo "| x | fork of \`example/pack@skills/one\` | no | - | - | \`${FIRST:0:10}\` |" >>"$R/SKILLS.md"
expect "SKILLS.md row: compared with the default branch" "^example/pack has new commits: x$"

# jq.exe writes CRLF.
mkdir "$T/crlf" && printf '#!/bin/bash\n"%s" "$@" | sed "s/\\$/\\\\r/"\n' "$(command -v jq)" >"$T/crlf/jq" && chmod +x "$T/crlf/jq"
PATH="$T/crlf:$PATH" expect "jq with CRLF output: reported" "1.0.11 is out, 1.0.0 installed: one two$"

lock 1.0.0 0123456789012345678901234567890123456789
expect "unknown commit: not reported as current" "not found: one two$" "all current"
lock 1.0.0
BASE="file://$T/nowhere" expect "network failure: not reported as current" "example/pack not checked" "all current"
echo '{' >"$R/skills-lock.json"
expect "unreadable lock: not reported as current" "skills-lock.json missing or unreadable" "all current"

echo "pass=$pass fail=$fail"
[ "$fail" -eq 0 ]
