#!/bin/bash
# Offline tests for install-skills.sh: pruning, pins. Network calls stubbed: fake npx
# and git fail, skills.sh API points at a closed port.
set -uo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/install-skills.sh"
pass=0 fail=0
check() { # <name> <condition...>
  local name=$1
  shift
  if "$@"; then
    echo "ok   $name"
    pass=$((pass + 1))
  else
    echo "FAIL $name"
    fail=$((fail + 1))
  fi
}

T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
mkdir -p "$T/repo/templates/hooks" "$T/repo/skills/myfork" "$T/bin" "$T/claude/skills"
cp "$SRC" "$T/repo/templates/hooks/"
echo "---" >"$T/repo/skills/myfork/SKILL.md"
printf '#!/bin/sh\nexit 1\n' >"$T/bin/npx"
# git: network URLs fail, local ones reach real git (`*` listing below).
printf '#!/bin/sh\ncase "$*" in *://github.com*) exit 1 ;; esac\nexec %s "$@"\n' "$(command -v git)" >"$T/bin/git"
chmod +x "$T/bin/npx" "$T/bin/git"
echo "example/repo listed" >"$T/repo/skills.txt"
# A valid lock that pins none of the repos below.
UNRELATED='{"version": 2, "skills": {"z": {"source": "example/unrelated", "commit": "0123456789012345678901234567890123456789"}}}'
echo "$UNRELATED" >"$T/repo/skills-lock.json"
# State left by a previous session.
for s in dropped listed myfork; do
  mkdir -p "$T/claude/skills/$s" && echo "---" >"$T/claude/skills/$s/SKILL.md"
done
touch "$T/claude/skills/stray-file"
# Dropped skill linked to a dir outside target: unlink only, never empty it.
mkdir -p "$T/outside/linked" && echo "---" >"$T/outside/linked/SKILL.md"
ln -s "$T/outside/linked" "$T/claude/skills/linked"

PATH="$T/bin:$PATH" SKILLS_DOWNLOAD_URL=http://127.0.0.1:9 CLAUDE_PROJECT_DIR= \
  bash "$T/repo/templates/hooks/install-skills.sh" "$T/claude" >"$T/out" 2>&1

check "skill dropped from skills.txt is removed" test ! -e "$T/claude/skills/dropped"
check "listed skill that failed to install keeps last session's copy" test -f "$T/claude/skills/listed/SKILL.md"
check "local fork is kept" test -f "$T/claude/skills/myfork/SKILL.md"
check "non-directory entry left alone" test -e "$T/claude/skills/stray-file"
check "dropped symlinked skill is unlinked" test ! -L "$T/claude/skills/linked"
check "symlink target outside skills/ is untouched" test -f "$T/outside/linked/SKILL.md"
check "prune reported in status output" grep -q "removed 2 skill(s) no longer listed: dropped linked" "$T/out"

# `*` line: names come from the repo's skills/ tree.
U="$T/up/example/whole"
mkdir -p "$U/skills/alpha" "$U/skills/beta"
echo "---" >"$U/skills/alpha/SKILL.md"
echo "---" >"$U/skills/beta/SKILL.md"
git -C "$U" init -q && git -C "$U" add . &&
  git -C "$U" -c user.name=t -c user.email=t@t commit -qm init &&
  git -C "$U" config uploadpack.allowFilter true
echo "example/whole *" >"$T/repo/skills.txt"
mkdir -p "$T/claude/skills/stale" && echo "---" >"$T/claude/skills/stale/SKILL.md"
PATH="$T/bin:$PATH" SKILLS_DOWNLOAD_URL=http://127.0.0.1:9 SKILLS_GIT_BASE="file://$T/up" CLAUDE_PROJECT_DIR= \
  bash "$T/repo/templates/hooks/install-skills.sh" "$T/claude" >"$T/out2" 2>&1
check "\`*\` expands to the repo's skills" grep -q "2 of 2 skills failed to install: alpha beta" "$T/out2"
check "\`*\` listed: unlisted skill pruned" test ! -e "$T/claude/skills/stale"

# `*` repo unreachable: report it, prune nothing.
mkdir -p "$T/claude/skills/stale" && echo "---" >"$T/claude/skills/stale/SKILL.md"
echo "example/missing *" >"$T/repo/skills.txt"
PATH="$T/bin:$PATH" SKILLS_DOWNLOAD_URL=http://127.0.0.1:9 SKILLS_GIT_BASE="file://$T/up" CLAUDE_PROJECT_DIR= \
  bash "$T/repo/templates/hooks/install-skills.sh" "$T/claude" >"$T/out3" 2>&1
check "\`*\` unlisted: reported" grep -q "could not list example/missing" "$T/out3"
check "\`*\` unlisted: nothing pruned" test -f "$T/claude/skills/stale/SKILL.md"

# Both manifests with CRLF (Windows checkout): names lose the \r.
for s in crlf crlfrepo; do
  mkdir -p "$T/proj" "$T/claude/skills/$s" && echo "---" >"$T/claude/skills/$s/SKILL.md"
done
printf 'example/repo crlfrepo\r\n' >"$T/repo/skills.txt"
printf '# comment\r\nexample/other crlf\r\n' >"$T/proj/skills.txt"
PATH="$T/bin:$PATH" SKILLS_DOWNLOAD_URL=http://127.0.0.1:9 CLAUDE_PROJECT_DIR="$T/proj" \
  bash "$T/repo/templates/hooks/install-skills.sh" "$T/claude" >"$T/out4" 2>&1
check "CRLF consumer manifest: failed skill keeps last session's copy" test -f "$T/claude/skills/crlf/SKILL.md"
check "CRLF repo manifest: failed skill keeps last session's copy" test -f "$T/claude/skills/crlfrepo/SKILL.md"
check "CRLF manifests: names reported without CR" grep -q "failed to install: crlfrepo crlf\. See" "$T/out4"

# Pinned repo (skills-lock.json): the locked commit is installed, though upstream moved on.
# Fake CLI `install`: restores each lock entry from the local upstream, at its commit.
P="$T/up/example/pinned"
mkdir -p "$P/skills/one" "$P/skills/two"
echo "reviewed" | tee "$P/skills/one/SKILL.md" >"$P/skills/two/SKILL.md"
ci() { git -C "$P" add . && git -C "$P" -c user.name=t -c user.email=t@t commit -qm "$1"; }
git -C "$P" init -q && ci reviewed
PIN=$(git -C "$P" rev-parse HEAD)
echo "unreviewed" | tee "$P/skills/one/SKILL.md" >"$P/skills/two/SKILL.md"
ci moved
cat >"$T/bin/npx" <<'SH'
#!/bin/bash
echo "$*" >>"$NPX_LOG"
[ "$3" = install ] || { echo "Error: stub only installs from a lock"; exit 1; }
jq -r '.skills | to_entries[] | "\(.key) \(.value.source) \(.value.commit)"' skills-lock.json |
  while read -r s src commit; do
    mkdir -p ".claude/skills/$s"
    git -C "$UP/$src" show "$commit:skills/$s/SKILL.md" >".claude/skills/$s/SKILL.md" 2>/dev/null ||
      { rm -r ".claude/skills/$s"; echo "x  Failed to restore $s"; exit 1; }
  done
SH
lock() { # <commit>
  jq -n --arg c "$1" '{version: 2, skills: (["one", "two"] | map({(.): {source: "example/pinned",
    sourceType: "github", ref: "1.0.0", commit: $c, computedHash: "x", skillPath: "skills/\(.)/SKILL.md"}}) | add)}' \
    >"$T/repo/skills-lock.json"
}
run() { # <out> [consumer dir]: skills.sh would serve the unreviewed copy, if asked
  PATH="$T/bin:$PATH" UP="$T/up" NPX_LOG="$T/npx.log" SKILLS_DOWNLOAD_URL="file://$T/api" \
    SKILLS_GIT_BASE="file://$T/up" CLAUDE_PROJECT_DIR="${2:-}" \
    bash "$T/repo/templates/hooks/install-skills.sh" "$T/claude" >"$1" 2>&1
}
for s in one two three; do
  mkdir -p "$T/api/api/download/example/pinned"
  echo '{"files": [{"path": "SKILL.md", "contents": "unreviewed"}]}' >"$T/api/api/download/example/pinned/$s"
done
installed() { cat "$T/claude/skills/$1/SKILL.md" 2>/dev/null; }

lock "$PIN"
echo "example/pinned one" >"$T/repo/skills.txt"
run "$T/out5"
check "pinned: reviewed commit installed though upstream moved" test "$(installed one)" = reviewed
check "pinned: locked skill not listed in skills.txt is not installed" test ! -e "$T/claude/skills/two"
check "pinned: reported installed" grep -q "^skills.txt: 1 skills installed" "$T/out5"
check "skills CLI runs at an exact version" grep -qE '^-y skills@[0-9]+\.[0-9]+\.[0-9]+ ' "$T/npx.log"

echo "example/pinned two" >"$T/proj/skills.txt"
run "$T/out6" "$T/proj"
check "pinned: a consumer's list gets the central pin" test "$(installed two)" = reviewed

echo "example/pinned *" >"$T/repo/skills.txt"
rm -r "$T/claude/skills/one" "$T/claude/skills/two"
run "$T/out7"
check "pinned: \`*\` installs the locked skills" test "$(installed one)$(installed two)" = reviewedreviewed

rm -r "$T/claude/skills/one"
echo "Example/Pinned one three" >"$T/repo/skills.txt"
run "$T/out8"
check "pinned: skill missing from the lock is never installed" test ! -e "$T/claude/skills/three"
check "pinned: skill missing from the lock is named" grep -q "not in skills-lock.json: three" "$T/out8"
check "pinned: the other skills of the line still install" test "$(installed one)" = reviewed
check "pinned: failure gives the locked commit to read" grep -q "Example/Pinned is pinned: .* at commit $PIN, never at HEAD" "$T/out8"
check "unpinned: failure does not mention a pin" sh -c '! grep -q "is pinned" "$1"' - "$T/out4"

for spelling in example/pinned.git "example/pinned#main" example/pinned@main; do
  rm -rf "$T/claude/skills/one"
  echo "$spelling one" >"$T/repo/skills.txt"
  run "$T/out10"
  check "pinned: $spelling installs the reviewed commit" test "$(installed one)" = reviewed
done

for spelling in example/pinned/ https://github.com/example/pinned "https://github.com//example/pinned?x=y" \
  git@github.com:example/pinned.git github:example/pinned www.github.com/example/pinned \
  ./example/pinned example/%70inned; do
  rm -rf "$T/claude/skills/one"
  : >"$T/npx.log"
  echo "$spelling one" >"$T/repo/skills.txt"
  run "$T/out10"
  check "$spelling: nothing installed" test ! -e "$T/claude/skills/one" -a ! -s "$T/npx.log"
  check "$spelling: reported" grep -qF "write it as owner/repo: $spelling" "$T/out10"
done

mkdir -p "$T/api/api/download/example/other" && cp "$T/api/api/download/example/pinned/one" "$T/api/api/download/example/other/"
printf 'example/pinned one\nexample/other one\n' >"$T/repo/skills.txt"
run "$T/out11"
check "pinned: same name from an unpinned repo does not replace it" test "$(installed one)" = reviewed
check "pinned: name clash reported" grep -q "example/other: not installed, a pinned repository provides the same name: one" "$T/out11"

touch "$T/claude/skills/one/removed-upstream"
echo "example/pinned one" >"$T/repo/skills.txt"
run "$T/out12"
check "file removed upstream is removed on reinstall" test ! -e "$T/claude/skills/one/removed-upstream"

for bad in 0123456789012345678901234567890123456789 0123456789 "" not-json empty missing; do
  rm -rf "$T/claude/skills/one"
  case "$bad" in
    not-json) echo '{"example/pinned"' >"$T/repo/skills-lock.json" ;;
    empty) echo '{}' >"$T/repo/skills-lock.json" ;;
    missing) rm "$T/repo/skills-lock.json" ;;
    *) lock "$bad" ;;
  esac
  echo "example/pinned one" >"$T/repo/skills.txt"
  run "$T/out9"
  check "pinned: bad lock ($bad) installs nothing" test ! -e "$T/claude/skills/one"
  check "pinned: bad lock ($bad) reported as a failure" grep -q "1 of 1 skills failed to install: one" "$T/out9"
done
echo "example/pinned *" >"$T/repo/skills.txt"
run "$T/out13"
check "pinned: \`*\` with no lock warns against HEAD" grep -q "example/pinned is pinned: .*never at HEAD" "$T/out13"

echo "pass=$pass fail=$fail"
[ "$fail" -eq 0 ]
