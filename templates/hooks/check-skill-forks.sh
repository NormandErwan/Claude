#!/bin/bash
# Check each SKILLS.md row tracked upstream against its upstream: last commit on
# the upstream path vs the pinned `Upstream commit`. Catches upstream moves that
# no local edit would trigger a recheck for. This repo only, run at session start.
#
# Tracked rows: forks (Source `fork of `repo@path``), and uploaded skills.txt
# skills (Source `skills.txt `repo@path``, Web yes) - their zip is built from the
# pin, so a move means re-zip. .claude/hooks/check-skills.sh makes sure every
# uploaded skills.txt row carries `repo@path` and a pin.
#
# Pinned repos (skills-lock.json): the latest release tag vs the locked commit. A
# release is reported when it changes a locked skill, unless SKILLS.md `Refused
# releases` names it.
#
# $1 - repo root holding SKILLS.md and skills-lock.json
#
# Prints, for forks then for pinned repos, one line per entry that moved or could
# not be checked, or one line if all are current. No `set -e`: a blocked clone must not abort startup.
set -uo pipefail

ROOT="${1:?usage: check-skill-forks.sh <repo-root>}"
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

# Positional columns: | Skill | Source | Web | Sent version | Sent tree | Upstream commit |
# ($2..$7). Layout guarded by check-skills.sh check 0: change both scripts together.
# Out: name repo path pin
awk -F'|' '$3 ~ /fork of `/ || ($3 ~ /skills\.txt `[^`]*@/ && $4 ~ /yes/) {
    gsub(/ /, "", $2); split($3, src, "`"); split(src[2], rp, "@"); gsub(/[ `]/, "", $7)
    print $2, rp[1], rp[2], $7 }' "$ROOT/SKILLS.md" >"$WORK/forks"

# Out: repo commit version path,path... (tab-separated; commits that differ are
# joined, and reported below as not found)
# CR stripped: jq.exe writes CRLF.
lock_error=
jq -r '.skills | to_entries | group_by(.value.source)[] | [.[0].value.source,
  (map(.value.commit // "" | if . == "" then "(none)" else . end) | unique | join(",")),
  (.[0].value.ref // "no version"),
  (map(.value.skillPath | rtrimstr("/SKILL.md")) | join(","))] | @tsv' \
  "$ROOT/skills-lock.json" 2>/dev/null | tr -d '\r' >"$WORK/pins" || lock_error=1

CAP=()
command -v timeout >/dev/null 2>&1 && CAP=(timeout 20)
# Commits and trees only: enough for `git log -- path`, a fraction of a full clone.
# SKILLS_GIT_BASE overrides the host (tests).
for repo in $({ cut -d' ' -f2 "$WORK/forks"; cut -f1 "$WORK/pins"; } | sort -u); do
  ${CAP[@]+"${CAP[@]}"} git clone -q --bare --filter=blob:none "${SKILLS_GIT_BASE:-https://github.com}/$repo.git" "$WORK/${repo//\//_}" 2>/dev/null &
done
wait

total=0
report=()
while read -r name repo path pin; do
  total=$((total + 1))
  dir="$WORK/${repo//\//_}"
  # A clone cut by the timeout can leave a dir with no HEAD.
  if ! git -C "$dir" rev-parse -q --verify HEAD >/dev/null 2>&1; then
    report+=("$name: clone of $repo failed, not checked.")
    continue
  fi
  # Pin = last commit checked, not last commit on the path: moved means a
  # commit on the path since the pin.
  if ! git -C "$dir" cat-file -e "$pin^{commit}" 2>/dev/null; then
    report+=("$name: pinned commit $pin not found in $repo.")
  elif [ -z "$(git -C "$dir" ls-tree HEAD -- "$path")" ]; then
    report+=("$name: $path not found in $repo HEAD - upstream may have moved it.")
  else
    last=$(git -C "$dir" log -1 --format=%h --abbrev=10 "$pin..HEAD" -- "$path")
    [ -n "$last" ] && report+=("$name: upstream changed $path since $pin (latest $last) - update it per SKILLS.md.")
  fi
done <"$WORK/forks"

if [ ${#report[@]} -eq 0 ]; then
  echo "Skill forks: $total checked against upstream, all current."
else
  echo "Skill forks: ${#report[@]} of $total need attention."
  printf '%s\n' "${report[@]}"
fi

current=()
report=()
[ -z "$lock_error" ] && [ -s "$WORK/pins" ] || report+=("skills-lock.json missing or unreadable, some or all pinned repos not checked.")
while IFS=$'\t' read -r repo pin version paths; do
  dir="$WORK/${repo//\//_}"
  if ! git -C "$dir" rev-parse -q --verify HEAD >/dev/null 2>&1; then
    report+=("$repo: clone failed, not checked.")
    continue
  fi
  if ! git -C "$dir" cat-file -e "$pin^{commit}" 2>/dev/null; then
    report+=("$repo: locked commit $pin not found.")
    continue
  fi
  # Sorted without the v: git would rank every v1.0.0 above 2.0.0.
  latest=$(git -C "$dir" tag | sed -nE 's/^v?([0-9]+\.[0-9]+)$/\1.0 &/p; s/^v?([0-9]+\.[0-9]+\.[0-9]+)$/\1 &/p' |
    sort -t. -k1,1n -k2,2n -k3,3n | tail -1 | cut -d' ' -f2)
  if [ -z "$latest" ]; then
    report+=("$repo: no x.y or x.y.z release tag, not checked.")
    continue
  fi
  changed=
  if ! git -C "$dir" merge-base --is-ancestor "$latest" "$pin" &&
    ! grep -qF "| \`$repo\` | $latest |" "$ROOT/SKILLS.md"; then
    IFS=, read -ra dirs <<<"$paths"
    # --no-renames: rename detection would download blobs.
    if ! files=$(git -C "$dir" diff --name-only --no-renames "$pin" "$latest" -- "${dirs[@]}" 2>/dev/null); then
      report+=("$repo: diff $version..$latest failed, not checked.")
      continue
    fi
    for d in "${dirs[@]}"; do
      grep -qF "$d/" <<<"$files" && changed+=" ${d##*/}"
    done
    # A SKILL.md at the repository root has no directory to name.
    [ -z "$files" ] || changed=${changed:- SKILL.md}
  fi
  if [ -z "$changed" ]; then
    current+=("$repo $version")
    continue
  fi
  branch="chore/update-${repo##*/}-$latest"
  line="$repo $latest (pinned: $version) changes:$changed."
  if ${CAP[@]+"${CAP[@]}"} git -C "$ROOT" ls-remote --exit-code --heads origin "refs/heads/$branch" >/dev/null 2>&1; then
    report+=("$line Its review is already on branch $branch: remind the owner to merge or refuse its PR, do not review it again.")
  else
    report+=("$line Sessions keep $version until the owner merges an update: review it now, per SKILLS.md \`Pinned releases\`.")
  fi
done <"$WORK/pins"

[ ${#current[@]} -eq 0 ] || printf 'Pinned skills: %s, no newer release to review.\n' "${current[@]}"
[ ${#report[@]} -eq 0 ] || printf 'Pinned skills: %s\n' "${report[@]}"
