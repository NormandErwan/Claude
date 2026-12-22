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
# baseline for check 4 = this HEAD
git update-ref refs/remotes/origin/main HEAD && git checkout -q -b base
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

# --- push detection
run "clean tree" 0
run "non-push command" 0 "echo git push"

# --- uploaded skills/ skill: version, tree, re-send (checks 3, 4)
case_on version
row_tree() { git ls-tree HEAD:skills/write-french | grep -vE $'\t(evals|evidence\\.md)$' | git mktree | cut -c1-10; }
echo x >>skills/write-french/SKILL.md && commit edit
run "edit without bump" 2
sed -i 's/^version: .*/version: 9.9.9/' skills/write-french/SKILL.md && commit bump
run "bump, row not updated" 2
sed -i "/^| write-french /s/| [0-9.]* | \`[0-9a-f]*\`/| 9.9.9 | \`$(row_tree)\`/" SKILLS.md && commit row
run "row updated" 0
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
case_on new-npx
sed -i 's/^NormandErwan\/claude-casebook .*/& pdf/' skills.txt && commit npx-add
run "new skills.txt skill without row" 2
case_on rm-npx
sed -i 's/ prevent-drift//' skills.txt && commit npx-rm
run "row left for removed skills.txt skill" 2
case_on rm-wild
sed -i '/^addyosmani\/agent-skills /d' skills.txt && commit wild-rm
run "rows left for a removed wildcard repo" 2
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
run "Web yes, never sent" 2
case_on npx-no-path
sed -i 's/^| backlog | skills.txt `NormandErwan\/claude-casebook` | no |/| backlog | skills.txt `NormandErwan\/claude-casebook` | yes |/' SKILLS.md && commit npx-yes
run "uploaded skills.txt skill without repo@path" 2
case_on not-uploaded
echo x >>skills/write-guide/SKILL.md && commit not-uploaded
run "edit to a Web no skill" 0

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
# --- third-party skills locked (check 8)
case_on unlocked-skill
sed -i 's/^addyosmani\/agent-skills .*/& pdf/' skills.txt
sed -i 's/^| backlog |.*/&\n| pdf | skills.txt `addyosmani\/agent-skills` | no | - | - | - |/' SKILLS.md && commit unlocked
run "third-party skill not in skills-lock.json" 2
case_on unlocked-repo
echo "example/pack *" >>skills.txt && commit unlocked-repo
run "third-party repo not in skills-lock.json" 2
case_on short-commit
sed -i 's/"commit": "\(.\{10\}\)[0-9a-f]*"/"commit": "\1"/' skills-lock.json && commit short
run "short commit in skills-lock.json" 2
case_on mixed-commits
sed -i '0,/"commit": "[0-9a-f]*"/s//"commit": "0123456789012345678901234567890123456789"/' skills-lock.json && commit mixed
run "two commits for one repo in skills-lock.json" 2

case_on other-repo
sed -i '/^| guide-purchase/d' SKILLS.md && commit drop
git init -q "$T/other"
run "push from another repo (allowed)" 0 "git push" "$T/other"
case_on rebase
git commit -q --amend -m rebased --date=2020-01-01
run "rebase: new hash, same tree" 0

echo "pass=$pass fail=$fail"
((fail == 0))
