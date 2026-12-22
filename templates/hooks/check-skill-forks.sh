#!/bin/bash
# Report skills whose upstream moved past the commit this repo tracks. This repo
# only, run at session start. Tracked:
#   - skills-lock.json: the installed skills. Locked at a version tag -> compared
#     with the latest tag of the same form (0.6.20, backlog--v0.6.0). Locked at a
#     commit -> compared with the default branch.
#   - SKILLS.md rows with an `Upstream commit`: forks and claude.ai uploads,
#     compared with the default branch.
#
# $1 - repo root holding SKILLS.md and skills-lock.json
#
# Prints one line per update or failed check, or one line if all are current.
# No `set -e`: a blocked clone must not abort startup.
set -uo pipefail

ROOT="${1:?usage: check-skill-forks.sh <repo-root>}"
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
report=()

# Tracked skills, one per line: name repo path commit ref. CR: jq.exe writes CRLF.
jq -r '.skills | to_entries[] | "\(.key) \(.value.source) \(.value.skillPath | rtrimstr("/SKILL.md")) \(.value.commit) \(.value.ref)"' \
  "$ROOT/skills-lock.json" 2>/dev/null | tr -d '\r' >"$WORK/tracked"
[ "${PIPESTATUS[0]}" = 0 ] && [ -s "$WORK/tracked" ] || report+=("skills-lock.json missing or unreadable, its skills not checked.")
# Positional columns: | Skill | Source | Web | Sent version | Sent tree | Upstream commit |
# ($2..$7). Layout guarded by check-skills.sh check 0: change both scripts together.
awk -F'|' '$3 ~ /`[^`]*@/ {
    gsub(/ /, "", $2); split($3, src, "`"); split(src[2], rp, "@"); gsub(/[ `]/, "", $7)
    print $2, rp[1], rp[2], $7, "-" }' "$ROOT/SKILLS.md" >>"$WORK/tracked"

CAP=()
command -v timeout >/dev/null 2>&1 && CAP=(timeout 20)
# Commits and trees only, a fraction of a full clone. SKILLS_GIT_BASE: tests.
for repo in $(cut -d' ' -f2 "$WORK/tracked" | sort -u); do
  ${CAP[@]+"${CAP[@]}"} git clone -q --bare --filter=blob:none \
    "${SKILLS_GIT_BASE:-https://github.com}/$repo.git" "$WORK/${repo//\//_}" 2>/dev/null &
done
wait

while read -r name repo path commit ref; do
  dir="$WORK/${repo//\//_}"
  target=HEAD
  # Version tag: its form is the ref without the trailing version number.
  if [[ "$ref" =~ ^(.*[^0-9.])?[0-9]+(\.[0-9]+)+$ ]]; then
    form=${BASH_REMATCH[1]}
    target=$form$(git -C "$dir" tag 2>/dev/null | sed -n "s|^$form\([0-9][0-9.]*\)\$|\1|p" |
      sort -t. -k1,1n -k2,2n -k3,3n | tail -1)
  fi
  # --no-renames: rename detection would download blobs.
  if ! files=$(git -C "$dir" diff --name-only --no-renames "$commit" "$target" -- "$path" 2>/dev/null); then
    what="$repo not checked, clone failed or $commit not found"
  elif [ -z "$files" ] || grep -qF "| \`$repo\` | $target |" "$ROOT/SKILLS.md"; then
    continue # current, or in SKILLS.md `Refused releases`
  elif [ "$target" = HEAD ]; then
    what="$repo has new commits"
  else
    what="$repo $target is out, $ref installed"
  fi
  printf '%s\t%s\n' "$what" "$name"
done <"$WORK/tracked" | sort -u |
  awk -F'\t' '$1 != last { printf "%s%s:", (NR > 1 ? "\n" : ""), $1; last = $1 }
    { printf " %s", $2 } END { if (NR) print "" }' >"$WORK/updates"

while IFS= read -r line; do
  if [[ "$line" == *" is out, "* ]]; then
    read -r repo version _ <<<"$line"
    branch="chore/update-${repo##*/}-$version"
    ${CAP[@]+"${CAP[@]}"} git -C "$ROOT" ls-remote --exit-code --heads origin "refs/heads/$branch" >/dev/null 2>&1 &&
      line+=" (already reviewed on branch $branch: only remind the owner to merge or refuse its PR)"
  fi
  report+=("$line")
done <"$WORK/updates"

if [ ${#report[@]} -eq 0 ]; then
  echo "Skill updates: $(wc -l <"$WORK/tracked" | tr -d ' ') checked against upstream, all current."
else
  echo "Skill updates: follow SKILLS.md, \`Locked skills\` for a version that is out, \`Procedure\` 4 for new commits."
  printf '%s\n' "${report[@]}"
fi
