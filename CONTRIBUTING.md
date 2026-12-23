# Contributing

Governs changes to this repo's own files: `CLAUDE.md`, `CLAUDE.web.md`, `SKILLS.md`,
`PROVENANCE.md`, `RETROSPECTIVE.md`, `skills-lock.json`, and skills. A consumer repo never edits
these: its `.claude/CLAUDE.md` is regenerated from this repo's at every session (see
`README.md`).

## Index

Read only the sections your task needs:

- Editing `CLAUDE.md` or `CLAUDE.web.md` -> `Rule maintenance`, `Testing a rule change`,
  `PROVENANCE.md`, `CLAUDE.web.md`, `Skills`.
- Editing a skill -> `Skills`, `Rule maintenance`, `Testing a rule change`, `PROVENANCE.md`.
- Editing `skills-lock.json` or `SKILLS.md` -> `Skills`.
- Publishing a skill, or a new version of a published one -> `Skills` `Publication threshold`.
- Editing `PROVENANCE.md` -> `PROVENANCE.md`.
- Processing `RETROSPECTIVE.md` entries -> `RETROSPECTIVE.md`, then the rows above for each file
  the change touches.
- Before claiming a change done -> `Checks`.

## Checks

The checks that block a merge are the jobs of `.github/workflows/checks.yml`. The steps of its
`skills-inventory` job run offline: they are this repo's tests for `CLAUDE.md` `Claude Code`
"run the verification commands locally first".

## Rule maintenance

- Every rule is provisional. Before adding one, extend an existing rule that covers the case.
- A rule earns its place with a logged incident (`PROVENANCE.md` or `RETROSPECTIVE.md`). A rule
  that costs more than it returns is deleted, not compensated by another rule.
- An outside skill compared with a rule of the same intent -> the rule counts as coverage only
  if its `PROVENANCE.md` row records a test; otherwise the skill stays a test candidate.
- An owner quote turned into a rule -> state whether it holds beyond the material it was said about. Unclear -> apply it to that material only, and offer the general rule as a structuring choice.
- Every rule reads trigger -> action. It goes in the `CLAUDE.md` section of its domain:
  `Behavior` (every session, mirrored to `CLAUDE.web.md`), or one of the code-only sections
  `Claude Code`, `Agents`, `Bootstrap`, `Retrospective`.
- Every `CLAUDE.md` change -> `write-prompt` pass first: exact trigger and action, fewest words a
  reader can follow. Cut a word only if the reader loses nothing; one idea per sentence.
- Before any review or test of a `CLAUDE.md` or skill wording -> its pass: `write-prompt` for
  `CLAUDE.md`, `write-skill` (which runs `write-prompt`) for a skill.
- Rule draft shown to the owner -> with its critical analysis: is the trigger observable when it
  must fire, escape hatches, cases where it overfires, overlap with a skill or the harness.
- A rule or example about phrasing is read against itself: does it break the rule it states?
- A rewrite of existing rules -> check each rule survives with its meaning, re-verify every
  factual claim in the rewritten text, and get an independent review before merging.

## Testing a rule change

- A change to always-on behavior, or to a rule gating push, PR, or deletion, gets an A/B test
  before merging. Other changes: name how the effect will be observed, and file a `test-run`
  row in `RETROSPECTIVE.md` with the criterion and its horizon (e.g. next 5 sessions). An observation counts only
  when the owner can judge the outcome by reading the reply, without taking the case apart;
  otherwise A/B test.
- The owner waives a test -> record the waiver and its reason in the rule's `PROVENANCE.md` row.
- An A/B test plan lists these steps, in this order:
  1. Review the proposed wording (`code-review-and-quality`). Review changed it -> run its
     wording pass again. Test that version.
  2. Run it with casebook `test-rule-change`'s `scripts/test-rule-change.py` (`claude plugin eval`; each arm's `CLAUDE.md` injected by a plugin `SessionStart` hook; `test-rule-change.py preflight` before any scored run). Start with a principle test on 2-3 cases; run the full set only if the owner asks. The plan gives each parameter (cases, arms, runs per arm) with the reason for its value, and its cost estimated from a pilot on the same runner. Testing how a real `CLAUDE.md` is framed, or a case needing Bash where `bwrap`/`socat` are missing -> headless `claude -p` instead, keeping the fixture's `.claude/settings.json` and `templates/hooks/`; the plan names which condition applies. Rule adds a behavior agents never show unprompted -> no full baseline arm: a 1-2 run baseline pilot shows the failure, then only the new version runs the cases. Runner facts: `docs/research/2026-11-16-ab-test-harness.md`; how each runner compares with real sessions: `docs/research/2026-11-27-test-runner-fidelity.md`.
  3. Record the measure, result, and cost in the commit message and the rule's `PROVENANCE.md` row.

## PROVENANCE.md

- Add or meaningfully change a rule -> add or update its row in the next commit of the same PR
  (a commit cannot cite its own hash): date, section, wording, commit, rationale.
- A rewording adds a note to the existing row. A removal marks the row
  "retired (commit, date)".

## RETROSPECTIVE.md

- Processing `proposed` entries -> read the whole ledger first. An entry whose class matches a
  prior one goes to `find-cause`, not to a re-extension of the same rule.
- Processing -> take every attached repository's ledger together (e.g. NormandErwan/Intelligence,
  NormandErwan/claude-casebook): an entry can apply to another repository than the one it was filed in.
- Each decision cites the other rows on the same subject (grep the ledger for its date and
  subject), or says there are none.
- An entry needing an owner decision -> recall its incident and the rule in force, then its options and one recommendation. A question about several entries lists each one with its decision and reason.
- A premise about the origin session the ledger cannot confirm -> mark it `not checkable here`.
- A rule that only fires on one session's tool, file, or wording is out of scope.
- Entry already covered by a rule or skill, checked against its current text -> `no change`,
  naming what covers it.
- One occurrence whose change would need an A/B test -> `no change` until the class recurs.
- Entry accepted -> apply it in the processing session if the change fits in a few lines of
  existing files, needs no A/B test, and leaves no owner decision open. Otherwise add a
  `BACKLOG.md` task; `Landed in` reads `BACKLOG.md`, then the PR once it exists.
- Several entries needing a plan -> one independent agent per plan, given the context and the
  owner's decisions but not the draft; then compare with the draft.
- `applied` cites the PR carrying the change (`applied - PR#<n>`). An entry filed from another
  repo's ledger gets its new state there too, in a PR on that repo.

## CLAUDE.web.md

`CLAUDE.web.md` is the copy of `CLAUDE.md` for claude.ai sessions, pasted by hand into the
project preferences.

- Update it in the same commit as `CLAUDE.md`. Identical wording, minus code-only lines (npx,
  hooks, coding skills, git/PR, agents). Omit those lines, never reformulate them.
- It holds `Behavior` plus its own `Web-only` section, which is not derived from `CLAUDE.md`.
- Run `prevent-drift`'s check on the two files' matching sections before committing.
- Remind the owner to re-paste it into claude.ai.
- Editing it also refreshes `SKILLS.md`: see `Skills`.

## Skills

- Where each skill rule lives:
  - Inventory, claude.ai uploads and fork pins -> the `SKILLS.md` header.
  - Skills installed from other repositories: review, lock, refusal -> `SKILLS.md` `Locked skills`.
  - Writing, editing or testing a skill's wording -> `write-skill`.
  - When a skill is published -> `Publication threshold` below.
  - Skills a consumer repo adds -> `README.md` step 5.
- Editing `CLAUDE.web.md` or an uploaded skill -> refresh `SKILLS.md` per its header. Its hook
  checks it on push.
- `skills-lock.json` holds the core every consumer installs (owner, 2026-12-06, PR#163): the skills
  `CLAUDE.md` and `CONTRIBUTING.md` cite, plus general coding skills. A project-type skill goes
  in each consumer's own `skills-lock.json` instead.
- This repo is its own consumer: a skill left out of the core is not installed in this repo's
  sessions either. To use one, read it from its repo as `CLAUDE.md` `Bootstrap` 3 does.

### Publication threshold

A skill is published, on this repo's plugin marketplace and on claude.ai, once its full eval set
passes. This section says what passing means; `Testing a rule change` covers a change before its
merge. casebook says how to build and run the set:

- Arms, pilot, launch, cost cap -> [`test-rule-change`](https://github.com/NormandErwan/claude-casebook/blob/main/plugins/casebook/skills/test-rule-change/SKILL.md).
- Trigger set size and pass rates -> [`write-skill`, Track 3](https://github.com/NormandErwan/claude-casebook/blob/main/plugins/write-skill/skills/write-skill/evaluating-skills-with-subagents.md#track-3--description-optimization-trigger-evals).
- Worked example, `backlog` 0.6.0 -> [scored run](https://github.com/NormandErwan/claude-casebook/blob/main/docs/evidence/2026-12-20-backlog-0-6-0-scored-run/summary.md), [lessons](https://github.com/NormandErwan/claude-casebook/blob/main/docs/research/2026-12-21-orchestrator-sessions.md).

The set:

- Runner -> `claude plugin eval`, started by `test-rule-change.py` `preflight` then `run`, never typed by hand. Limit: it was compared with real sessions on two cases only, and agreed on both (`docs/research/2026-11-27-test-runner-fidelity.md`).
- Trigger cases -> one run each, with the skill. The Track 3 rates apply to the share of cases that load the skill.
- Behavior cases -> one per requirement of the skill's `SPEC.md` (no `SPEC.md` -> per rule of its `SKILL.md`).
- New behavior case -> first run it without the skill, at most twice. It never fails there -> it proves nothing: fix it.
- Requirement with no case that fails without the skill -> listed in `evidence.md` as uncovered, with the owner's reason.

Passing a behavior case:

- 2 runs with the skill, every grader passes both -> passed. A grader fails one of the two -> 2 more runs, which must both pass. Otherwise -> failed.
- Before counting a failed run -> read its transcript. Sandbox or judge error -> run it again. Fixture or grader at fault -> the owner decides the fix, then the case starts over.
- Failed case -> blocks publication, unless the owner accepts it as a known limit, recorded in `evidence.md`.

New version of a published skill:

- It changes a rule or the description -> the full set, in one run for all the changes it groups. Group them on an integration branch: CI tags a listed skill's new version as soon as it reaches `main`.
- It changes neither -> only the cases its changes touch.
- Compare with the published version: a case it passed and the new version fails is a regression, and a failed case as above.
  - Case, graders, runner and models unchanged -> use the published version's recorded result.
  - Otherwise, or the case targets the change -> run the published version too, 2 runs, built from its tag (no tag -> from the commit that recorded its `Sent version` in `SKILLS.md`).

Result -> `evidence.md`: version, writer and judge models, result per case, cost.
