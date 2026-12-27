# Publication threshold

A native skill is published, on this repo's plugin marketplace and on claude.ai, once its full eval
set passes. A fork is never listed on the marketplace (`SKILLS.md`). This file says what passing means; `CONTRIBUTING.md` `Testing a rule change` covers a change
before its merge. Skills uploaded before this threshold: `SKILLS.md` `Procedure` 3. casebook says how to build and run the set:

- Arms, pilot, launch, cost cap -> [`ab-test-instructions`](https://github.com/NormandErwan/claude-casebook/blob/main/plugins/ab-test-instructions/skills/ab-test-instructions/SKILL.md).
- Trigger set size and pass rates -> [`write-skill`, Track 3](https://github.com/NormandErwan/claude-casebook/blob/main/plugins/write-skill/skills/write-skill/evaluating-skills-with-subagents.md#track-3--description-optimization-trigger-evals).
- Worked example, `backlog` 0.6.0 -> [scored run](https://github.com/NormandErwan/claude-casebook/blob/main/docs/evidence/2026-12-20-backlog-0-6-0-scored-run/summary.md), [lessons](https://github.com/NormandErwan/claude-casebook/blob/main/docs/research/2026-12-21-orchestrator-sessions.md).

## The set

- Runner -> `claude plugin eval`, started by `ab-test-instructions.py` `preflight` then `run`, never typed by hand. Limit: it was compared with real sessions on eight cases, and agreed on all, one weakly (`docs/research/2026-11-27-test-runner-fidelity.md`, [six cases](https://github.com/NormandErwan/claude-casebook/blob/main/docs/evidence/2026-12-24-eval-vs-sessions/README.md)). Only one of the last six fails on it, and none was compared on Opus.
- Trigger cases -> one run each, with the skill. The Track 3 rates apply to the share of cases that load the skill.
- Behavior cases -> one per requirement of the skill's `SPEC.md` (no `SPEC.md` -> per rule of its `SKILL.md`).
- New behavior case -> first run it without the skill, at most twice. It never fails there -> it proves nothing: fix it.
- Requirement with no case that fails without the skill -> listed in `evidence.md` as uncovered, with the owner's reason.

## Passing a behavior case

- 5 runs with the skill. A run passes when every grader passes. All 5 pass -> passed. Exactly 4 pass -> 5 more runs, of which at least 4 must pass. Otherwise -> failed. Why: [measured noise](https://github.com/NormandErwan/claude-casebook/blob/main/docs/evidence/2026-12-24-eval-noise/README.md#what-it-means-for-the-number-of-runs).
- FAIL given by the judge (the model that grades replies), with or without the skill -> provisional. An independent reader grades that reply again, and its verdict replaces the judge's: no new run for a judge error. Why: a reader overturned 11 of 28 FAILs, and 1 of 122 PASSes ([first series](https://github.com/NormandErwan/claude-casebook/blob/main/docs/evidence/2026-12-24-eval-noise/README.md), [second](https://github.com/NormandErwan/claude-casebook/blob/main/docs/evidence/2026-12-24-skill-alone-vs-full-setup/README.md)).
  - Reader -> a fresh agent on Opus, given the [reader prompt](https://github.com/NormandErwan/claude-casebook/blob/main/docs/evidence/2026-12-24-eval-noise/reader-prompt.md) and no votes, setup names or earlier opinions.
  - What it reads -> every FAIL of the judge, mixed in random order with as many of its PASSes, from the same checks where there are any. A PASS it overturns counts too.
- Before counting a failed run -> read its transcript. Sandbox error -> run it again. Fixture or grader at fault -> the owner decides the fix, then the case starts over.
- Failed case -> blocks publication, unless the owner accepts it as a known limit, recorded in `evidence.md`.

## New version of a published skill

- It changes a rule or the description -> the full set, in one run for all the changes it groups. Group them on an integration branch: CI tags a listed skill's new version on `main` once its zip is sent (`SKILLS.md` `Procedure` 3).
- It changes neither -> only the cases its changes touch.
- Compare with the published version: a case it passed and the new version fails is a regression, and a failed case as above.
  - Case, graders, runner and models unchanged -> use the published version's recorded result.
  - Otherwise, or the case targets the change -> run the published version too, with the same number of runs, built from its tag (no tag -> from the commit that recorded its `Sent version` in `SKILLS.md`).

## Result

Record in `evidence.md`: version, writer and judge models, result per case, cost.
