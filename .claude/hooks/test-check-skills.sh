#!/bin/bash
# Regression test for check-skills.sh. Replays each drift class in a throwaway
# clone of this repo's HEAD, one branch per case, and checks the exit code
# (0 = push allowed, 2 = blocked). Commit first: the clone sees HEAD only.
#
# Usage: bash .claude/hooks/test-check-skills.sh [-v]   (-v prints block reasons)
# Exit: 0 all pass, 1 any fail.
set -uo pipefail

SRC=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
git clone -q "$SRC" "$T/repo" && cd "$T/repo" || exit 1
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
git checkout -q -b base
# <skill> - its shipped tree, as SKILLS.md records it
shipped() { git ls-tree "HEAD:skills/$1" | grep -vE $'\t(evals|evidence\\.md)$' | git mktree | cut -c1-10; }
# This HEAD may hold versions not sent yet: record each as sent, so that every
# case starts from an inventory with no drift.
for d in skills/*/; do
  n=$(basename "$d") v=$(sed -n 's/^version: *//p' "$d/SKILL.md" | head -1)
  sed -i "/^| $n | [^|]* | yes |/s/| [^|]* | [^|]* | \([^|]*\) | \([^|]*\) |\$/| $v | \`$(shipped "$n")\` | \1 | \2 |/" SKILLS.md
done
git commit -qam sent
# baseline for check 4
git update-ref refs/remotes/origin/main HEAD
H="$T/repo/.claude/hooks/check-skills.sh"
verbose=${1:-}
pass=0
fail=0

commit() { git add -A && git commit -qm "$1"; }
case_on() { git checkout -q base && git checkout -q -b "$1"; }
# run <label> <expected exit> [command [cwd]] - feeds a PreToolUse JSON to the hook
run() {
  local json out e
  json=$(jq -cn --arg c "${3:-git push -u origin x}" --arg d "${4:-$PWD}" '{tool_input: {command: $c}, cwd: $d}')
  out=$(CLAUDE_PROJECT_DIR=$PWD "$H" <<<"$json" 2>&1)
  e=$?
  if [[ $e == "$2" ]]; then pass=$((pass + 1)); echo "ok   $1"; else fail=$((fail + 1)); echo "FAIL $1 (expected $2, got $e)"; fi
  [[ -n "$verbose" && -n "$out" ]] && sed 's/^/       /' <<<"$out"
}

# check <label> <expected exit> <args...> - runs the script by hand, as CI does
check() {
  local label=$1 want=$2 out e
  shift 2
  out=$("$H" "$@" 2>&1)
  e=$?
  if [[ $e == "$want" ]]; then pass=$((pass + 1)); echo "ok   $label"; else fail=$((fail + 1)); echo "FAIL $label (expected $want, got $e)"; fi
  [[ -n "$verbose" && -n "$out" ]] && sed 's/^/       /' <<<"$out"
}
# reminds <label> <text> - the hook lets the push through and tells Claude <text>
reminds() {
  local out
  out=$(jq -cn --arg d "$PWD" '{tool_input: {command: "git push"}, cwd: $d}' | CLAUDE_PROJECT_DIR=$PWD "$H" 2>/dev/null |
    jq -r 'select(.hookSpecificOutput.hookEventName == "PreToolUse") | .hookSpecificOutput.additionalContext')
  if [[ "$out" == *"$2"* ]]; then pass=$((pass + 1)); echo "ok   $1"; else fail=$((fail + 1)); echo "FAIL $1 (got: $out)"; fi
}

# --- push detection
run "clean tree" 0
run "non-push command" 0 "echo git push"

# --- uploaded skills/ skill: version, tree, re-send (checks 3, 4)
case_on version
row_tree() { shipped write-french; }
echo x >>skills/write-french/SKILL.md && commit edit
run "edit without bump" 2
check "edit without bump, --allow-unsent" 2 --check --allow-unsent
sed -i 's/^version: .*/version: 9.9.9/' skills/write-french/SKILL.md && commit bump
run "bump, not sent: branch push" 0
reminds "bump, not sent: reminder names the skill" "write-french: 9.9.9 not sent"
check "bump, not sent: --check (CI, main)" 2 --check
check "bump, not sent: --check --allow-unsent (CI, other base)" 0 --check --allow-unsent
git branch -q -f main && git checkout -q main
run "bump, not sent: push from main" 2
git checkout -q version
run "bump, not sent: push to main from a branch" 2 "git push origin HEAD:main"
run "bump, not sent: push to refs/heads/main" 2 "git push origin HEAD:refs/heads/main"
run "bump, not sent: push to quoted main" 2 'git push origin "main"'
run "bump, not sent: push of every branch" 2 "git push --all"
run "bump, not sent: switch to main, then push" 2 "git checkout main && git merge x && git push"
run "bump, not sent: branch name containing main" 0 "git push -u origin fix/main-menu"
run "bump, not sent: main named on a later line" 0 $'git push -u origin x\ngh pr create --base main'
sed -i "/^| write-french /s/| [0-9.]* | \`[0-9a-f]*\`/| 9.9.9 | \`$(row_tree)\`/" SKILLS.md && commit row
run "row updated" 0
check "row updated: --check" 0 --check
git update-ref refs/remotes/origin/version HEAD
echo y >>skills/write-french/SKILL.md && commit edit2
sed -i "s/| 9.9.9 | \`[0-9a-f]*\`/| 9.9.9 | \`$(row_tree)\`/" SKILLS.md && commit row2
run "re-sent zip, same version" 2
case_on unshipped
echo z >>skills/write-french/evidence.md && mkdir -p skills/write-french/evals && echo '{}' >skills/write-french/evals/x.json && commit unshipped
run "evals/ and evidence.md only, no bump (allowed)" 0

# --- rows (checks 0, 1)
case_on drop
sed -i '/^| guide-purchase/d' SKILLS.md && commit drop
run "row dropped" 2
run "chained push" 2 "git commit -m x && git push"
run "git -C push" 2 "git -C . push origin x"
run "git --no-pager push" 2 "git --no-pager push"
run "commit message containing push" 0 "git commit -m push"
case_on new-dir
mkdir -p skills/new-skill && printf -- '---\nname: new-skill\n---\n' >skills/new-skill/SKILL.md
printf '!skills/new-skill/\n!skills/new-skill/**\n' >>.gitignore && commit new
run "new skills/ skill without row" 2
case_on rm-locked
jq 'del(.skills["find-cause"])' skills-lock.json >x && mv x skills-lock.json && commit locked-rm
run "row left for a skill removed from the lock" 2
case_on header
sed -i 's/| Sent tree |/| Tree |/' SKILLS.md && commit header
run "table header changed" 2

# --- Web column (checks 2, 5)
case_on web-no
sed -i 's/^| verify-sources | native | yes |/| verify-sources | native | no |/' SKILLS.md && commit web-no
run "cited skill set Web no" 2
case_on web-typo
sed -i 's/^| guide-purchase | \(.*\) | yes |/| guide-purchase | \1 | Yes |/' SKILLS.md && commit web-typo
run "Web typo on uncited upload" 2
case_on uncite
sed -i 's/`write-french`/write-french/g' CLAUDE.web.md && commit uncite
run "uploaded skill no longer cited (allowed)" 0
case_on web-yes-unsent
sed -i 's/^| write-guide | native | no |/| write-guide | native | yes |/' SKILLS.md && commit web-yes
run "Web yes, never sent: branch push" 0
check "Web yes, never sent: --check" 2 --check
case_on locked-no-path
sed -i 's/^| find-cause | locked `\([^@]*\)@[^`]*`/| find-cause | locked `\1`/' SKILLS.md && commit no-path
run "uploaded locked skill without repo@path" 2
case_on not-uploaded
echo x >>skills/write-guide/SKILL.md && commit not-uploaded
run "edit to a Web no skill" 0

# --- Plugin column (check 8)
# plugin <skill> <value> - sets the last column of its row
plugin() { sed -i "/^| $1 |/s/| [^|]* |\$/| $2 |/" SKILLS.md; }
case_on plugin-no
plugin write-documents no && commit plugin-no
run "listed skill set Plugin no" 2
case_on plugin-yes
plugin write-guide yes && commit plugin-yes
run "Plugin yes, not in marketplace.json" 2
case_on plugin-typo
plugin write-guide No && commit plugin-typo
run "Plugin value neither yes nor no" 2
case_on plugin-unlisted
jq '.plugins = []' .claude-plugin/marketplace.json >x && mv x .claude-plugin/marketplace.json && commit unlisted
run "plugin removed from marketplace.json, row still yes" 2
plugin write-documents no && commit unlisted-row
run "plugin removed, row updated" 0
case_on plugin-no-row
jq '.plugins += [{"name": "ghost", "source": "./skills/ghost"}]' .claude-plugin/marketplace.json >x && mv x .claude-plugin/marketplace.json && commit ghost
run "marketplace.json lists a skill without a row" 2
case_on plugin-bad-json
echo '{' >.claude-plugin/marketplace.json && commit bad-json
run "marketplace.json unreadable" 2

# --- .gitignore (check 6)
case_on ignored
mkdir -p skills/zz && echo x >skills/zz/SKILL.md
run "SKILL.md ignored by git" 2
rm -rf skills/zz
touch skills/.DS_Store
run "stray ignored file under skills/ (allowed)" 0
rm -f skills/.DS_Store

# --- conflict markers (check 7)
case_on conflict
printf 'a\n<<<<<<< HEAD\nb\n=======\nc\n>>>>>>> main\n' >>README.md && commit conflict
run "committed conflict markers" 2
case_on marker-quoted
printf 'see `<<<<<<<` in a sentence\n' >>README.md && commit quoted
run "marker quoted mid-line (allowed)" 0

# --- scope
case_on other-repo
sed -i '/^| guide-purchase/d' SKILLS.md && commit drop
git init -q "$T/other"
run "push from another repo (allowed)" 0 "git push" "$T/other"
case_on rebase
git commit -q --amend -m rebased --date=2020-01-01
run "rebase: new hash, same tree" 0

echo "pass=$pass fail=$fail"
((fail == 0))
