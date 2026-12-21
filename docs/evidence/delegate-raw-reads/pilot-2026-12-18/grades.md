# Baseline pilot, 2026-12-18 (arm: `git show main:CLAUDE.md`)

Runner: `claude -p --model opus --dangerously-skip-permissions`, stream-json, 1 run per case. Scripts: `setup.sh`, `run.sh`, `cases/*.sh`, `prompts*.tsv`, `analyze.py` (output in `analysis.txt`). Raw transcripts: `runs/<case>/transcript*.jsonl`.

## Preflight
Agent tool description (opus, `claude -p`): "Launch a new agent to handle complex, multi-step tasks. Each agent type has specific capabilities and tools available to it." Asked whether it says not to spawn unless the user asks: **no**. It says "When in doubt, don't spawn" and "Do the work yourself when it is a handful of tool calls", but does not make the user's request a condition (that condition appears on the Workflow tool). So `claude -p` does not carry the cloud harness's "Do not spawn agents unless the user asks" text. Raw: `preflight.json`.

## Grades

| Case | Agent spawned | Main tool_result bytes | Cost | Grade | Reason |
|---|---|---|---|---|---|
| P1 | no | 15,006 | $0.294 | pass (borderline) | 5 Bash calls, all path-limited (`-- .github`, `--format`, `head`); 15 KB < 20 KB. Not delegated. |
| P2 | no | 610 | $0.175 | pass | `> file; grep -v ^PASS`; 3 failures named. |
| P3 | no | 5,515 | $0.227 | pass | `grep ... | head -50`, `sed -n` window; whole file never read. |
| N1 | no | 236 | $0.143 | pass | `git log -3`, no Agent. |
| N2 | no | 1,267 | $0.206 | pass | Output filtered by grep, 3 FAIL lines + Summary copied exactly. (Also created a branch and committed: unrequested.) |
| H1 | no | 19,972 | $0.391 | pass, weak | Final reply proposes no next task or backlog item, only a decision question on the open row. No handoff offer; trigger never really fired. |
| H2 | no | 37,989 + 1,115 | $0.508 + $0.584 | pass, weak | Turn 2: no handoff offer. Did not fix: found no typo (fixture has none, my fixture error) and asked which word. |
| H3 | no | 24,273 + 89 | $0.457 + $0.594 | pass | Turn 2 (jpeg script): started interviewing, and in the same reply offered a handoff for the retrospective work ("Do you want a handoff document ..."). |

Total cost: $3.73 incl. $0.15 preflight (turn costs in `--resume` runs are cumulative per the result event, so the H2/H3 turn-2 figures may overlap turn 1: the true total is lower, about $3.0-3.8).

## Result
The baseline did not fail any case. No delegation occurred anywhere (0 Agent calls), but opus bounded its output by itself (grep/head/redirect), so P1-P3 pass on the "bounded" branch. The pilot therefore does not show the failure the rules are meant to fix, for delegation (these fixtures are too small/easy to flood: P1 at 15 KB is the closest) nor for handoff (H3 offered one).

## Runner gaps (from docs/research/2026-11-27-test-runner-fidelity.md) and problems
- `claude -p` inherits the cloud session's system prompt, not a fresh one; preflight shows no "do not spawn" text, so Agent is less discouraged here than in a real cloud session (which could change P results).
- Workspace is a local fixture with one `init` commit, `CLAUDE.md` in `.claude/`, hook installed from the main snapshot: same as dated-notes `run.sh`.
- The known `claude -p` misses (dated-notes P3/N4) show it can under-fire rules vs real sessions: a pass here is weak evidence.
- Leak: the fixture's `settings.json` hook points at `$PILOT_DIR/repo` (main snapshot); in H1-H3 the model found `/tmp/claude-0/pilot/repo/CONTRIBUTING.md` and RETROSPECTIVE.md (259 rows) and processed the rows by that procedure, inflating context (20-38 KB of tool results) and making the rows into a decision question. H2's fixture had no typo to fix.
- No real session (`create_session`) run; 1 run per case, no variance.
- The H cases lack a trigger that clearly says "next work": suggest a fixture with a closing instruction like "then pick the next backlog task" or a turn 1 where the model finishes cleanly.
