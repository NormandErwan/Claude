#!/bin/bash
# Push gate for SKILLS.md, the skill inventory. PreToolUse(Bash) hook: exit 2
# blocks the tool call, stderr goes to Claude. Exit 0 lets it through.
#
# Usage:
#   hook   - reads the tool call JSON on stdin, acts only on `git push`
#   manual - check-skills.sh --check [--allow-unsent] (same checks, no stdin)
#
# A bumped version whose zip is not sent yet (check 3) blocks only on the way to
# main: --check, a push from main or to main. Elsewhere it is a reminder: changes
# can wait on a branch for one eval run (docs/publication-threshold.md).
# CI passes --allow-unsent on a pull request whose base is not main.
#
# Reads committed state only (HEAD): a push sends commits, not the work tree.
# Fix a block by committing the fix, then push again.
#
# Checks, numbered as in the code below:
#   0. table header is the one both parsers expect
#   1. one row per skills/ skill, no row for a skill neither there nor in skills-lock.json
#   2. Web is yes or no; a skill CLAUDE.web.md cites is yes
#   3. uploaded skills/ skill: row version + tree match HEAD (tree without
#      evals/ and evidence.md: they are not shipped, so they need no bump)
#   4. uploaded skills/ skill: re-sent zip (tree moved since last push) has a new version
#   5. uploaded locked skill: row has `repo@path` + upstream pin
#   6. no SKILL.md under skills/ ignored by .gitignore (would never be committed)
#   7. no merge conflict markers in any committed file
#   8. Plugin is yes for a skill .claude-plugin/marketplace.json lists, no for any other
# Not checked: upstream moves (needs network) - templates/hooks/check-skill-forks.sh
# reports them at session start.
#
# Test: bash .claude/hooks/test-check-skills.sh - run it after any change here.
#
# Limits:
#   - push detection: `git [-C dir|-c k=v|--opt]... push` at command start or
#     after ; & |. Misses `bash -c "git push"`, subshells, aliases. A wider
#     match also fires on `echo git push` and heredocs.
#   - a pull request retargeted to main keeps its --allow-unsent result until its
#     next push; the run on main then fails.
#   - check 4 compares with the last push only: two zips of one version between
#     two pushes slip through.
set -uo pipefail

ROOT="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel)}"

hook=
unsent_blocks=1
if [[ "${1:-}" == --check ]]; then
  [[ "${2:-}" == --allow-unsent ]] && unsent_blocks=
else
  hook=1
  input=$(cat)
  cmd=$(jq -r '.tool_input.command // empty' <<<"$input")
  # git, global opts (-C dir, -c k=v, --x), push
  [[ "$cmd" =~ (^|[;&|][[:space:]]*)git([[:space:]]+-[Cc][[:space:]]+[^[:space:]]+|[[:space:]]+--[^[:space:]]+)*[[:space:]]+push ]] || exit 0
  # push run from another repo of the session: not ours to gate
  cwd=$(jq -r '.cwd // empty' <<<"$input")
  if [[ -n "$cwd" ]]; then
    top=$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null)
    [[ "$top" == "$(cd "$ROOT" && pwd -P)" ]] || exit 0
  fi
fi

cd "$ROOT" || exit 0
branch=$(git rev-parse --abbrev-ref HEAD)
# push naming main as its target, or every branch; or a switch to main in the same command
q=[\"\']
to_main=$'[[:space:]]push[^;&|\n]*([[:space:]:+]'"$q?(refs/heads/)?main$q?"$'([[:space:];&|]|$)|[[:space:]]--(all|mirror))'
switch_main="(checkout|switch)[[:space:]]+main([[:space:];&|]|$)"
[[ -n "$hook" && "$branch" != main && ! "$cmd" =~ $to_main && ! "$cmd" =~ $switch_main ]] && unsent_blocks=
manifest=SKILLS.md
# Column layout, shared with check-skill-forks.sh (positional awk in both).
# Change it here, in that script, and in SKILLS.md together.
header='| Skill | Source | Web | Sent version | Sent tree | Upstream commit | Plugin |'
errors=()
unsent=()

# rows: name|source|web|sent_version|sent_tree|upstream|plugin, from a manifest on stdin.
# Spaces stripped from every field, backticks from all but source (keeps `repo@path`).
rows() {
  awk -F'|' -v h="$header" '$0 == h { ok = 1; next }
    ok && /^\| *[a-z]/ {
      for (i = 2; i <= 8; i++) { gsub(/ /, "", $i); if (i != 3) gsub(/`/, "", $i) }
      print $2 "|" $3 "|" $4 "|" $5 "|" $6 "|" $7 "|" $8 }'
}

table=$(git show "HEAD:$manifest" 2>/dev/null)
current=$(rows <<<"$table")
cited=$(git show HEAD:CLAUDE.web.md | grep -o '`[a-z][a-z-]*`' | tr -d '`' | sort -u)
locked=$(git show HEAD:skills-lock.json 2>/dev/null | jq -r '.skills | keys[]' | tr -d '\r')
# skills/ entries holding a SKILL.md
dirs=$(git ls-tree --name-only HEAD skills/ | while read -r d; do
  git cat-file -e "HEAD:$d/SKILL.md" 2>/dev/null && echo "${d#skills/}"; done)

in_list() { grep -qx "$1" <<<"$2"; }
# Shipped tree of skill $1 at rev $2 (default HEAD): its tree minus evals/ and
# evidence.md, 10 chars.
skill_tree() {
  git ls-tree "${2:-HEAD}:skills/$1" 2>/dev/null | grep -vE $'\t(evals|evidence\\.md)$' | git mktree | cut -c1-10
}

# 0. header guard: a moved column must fail loudly, not misread every row.
# Stops here: with no parsable row every other check would cascade.
if ! grep -qxF "$header" <<<"$table"; then
  echo "push blocked: $manifest table header changed - expected: $header" >&2
  echo "Update the header in both parsers (this script, templates/hooks/check-skill-forks.sh)." >&2
  exit 2
fi

# 1. one row per skill, none extra
for name in $dirs; do
  grep -q "^$name|" <<<"$current" || errors+=("$name: no row - add it, decide Web")
done
while IFS='|' read -r name _; do
  [[ -z "$name" ]] || in_list "$name" "$dirs
$locked" || errors+=("$name: row for a skill neither in skills/ nor in skills-lock.json")
done <<<"$current"

# 2. Web value, then cited => uploaded
while IFS='|' read -r name _ web _; do
  [[ -z "$name" || "$web" == yes || "$web" == no ]] || errors+=("$name: Web is '$web', expected yes or no")
done <<<"$current"
for name in $cited; do
  in_list "$name" "$dirs
$locked" || continue
  grep -q "^$name|[^|]*|yes|" <<<"$current" || errors+=("$name: cited in CLAUDE.web.md, Web not yes")
done

# 8. Plugin value, then the marketplace's list both ways
if listed=$(git show HEAD:.claude-plugin/marketplace.json 2>/dev/null | jq -er '.plugins | map(.name) | join("\n")' 2>/dev/null | tr -d '\r'); then
  while IFS='|' read -r name _ _ _ _ _ plugin; do
    [[ -n "$name" ]] || continue
    expected=no
    in_list "$name" "$listed" && expected=yes
    [[ "$plugin" == "$expected" ]] ||
      errors+=("$name: Plugin is '$plugin', expected $expected (.claude-plugin/marketplace.json)")
  done <<<"$current"
  for name in $listed; do
    grep -q "^$name|" <<<"$current" || errors+=("$name: listed in .claude-plugin/marketplace.json, no row")
  done
else
  errors+=(".claude-plugin/marketplace.json: missing or unreadable, Plugin column not checked")
fi

# 6. SKILL.md ignored by git: its dir lacks the two .gitignore allowlist lines
ignored=$(git ls-files --others --ignored --exclude-standard -- 'skills/*/SKILL.md' | cut -d/ -f2 | sort -u)
for name in $ignored; do errors+=("skills/$name: ignored by git - add its two .gitignore lines"); done

# 7. merge conflict markers committed (a merge chained with later edits pushed them once)
for f in $(git grep -lE '^(<<<<<<<|>>>>>>>)( |$)' HEAD -- . 2>/dev/null | cut -d: -f2-); do
  errors+=("$f: merge conflict markers - resolve the merge, commit, push again")
done

# baseline for check 4: last pushed state of this branch, else main
for base in '@{u}' "origin/$branch" origin/main; do git rev-parse -q --verify "$base" >/dev/null && break; done
previous=$(git show "$base:$manifest" 2>/dev/null | rows)

while IFS='|' read -r name source web version tree upstream _; do
  [[ "$web" == yes ]] || continue
  if ! in_list "$name" "$dirs"; then
    # 5. locked skill: zipped from upstream, check-skill-forks.sh needs repo@path + pin
    [[ "$source" == *@* && "$upstream" =~ ^[0-9a-f]+$ ]] ||
      errors+=("$name: uploaded locked skill needs \`repo@path\` in Source and an Upstream commit")
    continue
  fi
  # 3. row matches the skill as committed
  head_tree=$(skill_tree "$name")
  head_version=$(git show "HEAD:skills/$name/SKILL.md" 2>/dev/null | sed -n 's/^version: *//p' | head -1)
  head_version=${head_version:-none}
  if [[ "$head_tree" != "$tree" ]]; then
    if [[ "$head_version" == "$version" ]]; then
      errors+=("$name: changed since the zip of $version - bump version, send zip, update row")
    else
      unsent+=("$name: $head_version not sent - before main: send zip, update row to $head_version + tree $head_tree")
    fi
  elif [[ "$head_version" != "$version" ]]; then
    errors+=("$name: row says $version, SKILL.md says $head_version")
  fi
  # 4. tree moved since last push with same version = same version shipped twice
  prev=$(grep "^$name|" <<<"$previous")
  # (a row rewritten for an unchanged shipped tree is not a re-send)
  if [[ -n "$prev" && "$(cut -d'|' -f5 <<<"$prev")" != "$tree" && "$(cut -d'|' -f4 <<<"$prev")" == "$version" &&
        "$(skill_tree "$name" "$base")" != "$head_tree" ]]; then
    errors+=("$name: tree changed since $base with version still $version - bump before re-sending")
  fi
done <<<"$current"

[[ -n "$unsent_blocks" ]] && errors+=(${unsent[@]+"${unsent[@]}"}) && unsent=()

if ((${#errors[@]} == 0)); then
  ((${#unsent[@]})) || exit 0
  reminder=$(printf 'allowed, unsent (procedure: %s header):\n' "$manifest"; printf -- '- %s\n' "${unsent[@]}")
  # Claude reads neither stderr nor plain stdout of a PreToolUse hook that exits 0.
  if [[ -n "$hook" ]]; then
    jq -n --arg c "$reminder" '{hookSpecificOutput: {hookEventName: "PreToolUse", additionalContext: $c}}'
  else
    echo "$reminder"
  fi
  exit 0
fi
printf 'push blocked (procedure: %s header):\n' "$manifest" >&2
printf -- '- %s\n' "${errors[@]}" >&2
exit 2
