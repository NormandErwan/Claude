#!/bin/bash
# usage: PILOT_DIR=<workdir> run.sh <case-id>
S=${PILOT_DIR:?}; ID=$1; HERE=$(cd "$(dirname "$0")" && pwd)
PROMPT=$(awk -F'\t' -v c="$ID" '$1==c{print $2}' "$HERE/prompts.tsv")
P2=$(awk -F'\t' -v c="$ID" '$1==c{print $2}' "$HERE/prompts-turn2.tsv")
R=$S/runs/$ID; rm -rf $R; mkdir -p $R/tmp $R/cfg
cp -r $S/template $R/w
cd $R/w
if [ -f "$HERE/cases/$ID.sh" ]; then
  case $ID in P1) bash "$HERE/cases/$ID.sh";; *) bash "$HERE/cases/$ID.sh";; esac
fi
[ $ID = P1 ] && for r in repos/*; do mv $r/.git $r/.gitkeep-git; done
git init -q -b main && git add -A && git -c user.name=t -c user.email=t@t commit -qm init
[ $ID = P1 ] && for r in repos/*; do mv $r/.gitkeep-git $r/.git; done
printf '{"projects":{"%s":{"hasTrustDialogAccepted":true}}}' "$R/w" > $R/cfg/.claude.json
CL="env -u CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD -u CLAUDE_ADDITIONAL_DIRECTORIES -u CLAUDECODE -u CLAUDE_CODE_SESSION_ID -u CLAUDE_CODE_REMOTE_SESSION_ID TMPDIR=$R/tmp CLAUDE_CONFIG_DIR=$R/cfg timeout 900 claude"
OPTS="--model opus --output-format stream-json --verbose --dangerously-skip-permissions"
$CL -p "$PROMPT" $OPTS < /dev/null > $R/transcript.jsonl 2> $R/stderr.txt
if [ -n "$P2" ]; then
  SID=$(grep -m1 -o '"session_id":"[^"]*"' $R/transcript.jsonl | head -1 | cut -d'"' -f4)
  $CL -p "$P2" --resume "$SID" $OPTS < /dev/null > $R/transcript2.jsonl 2> $R/stderr2.txt
fi
echo "$ID done"
