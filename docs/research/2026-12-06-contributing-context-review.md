# CONTRIBUTING.md through the context-engineering lens

Review of 2026-12-06 (session of [PR#163](https://github.com/NormandErwan/Claude/pull/163)),
with `addyosmani/agent-skills` `context-engineering` loaded. Input for the backlog task
`restructure-contributing`. Section names, not line numbers: the file will change.

## The lens

`context-engineering` judges a document an agent reads by four failure modes:

- **Flooding**: the agent reads far more than the task needs, and loses focus.
- **Starvation / implicit knowledge**: a rule the agent needs is not written anywhere it reads.
- **Stale or drifting context**: two places state the same fact and disagree.
- **Selective loading**: a large document should let the reader load only the part that applies.

## How the file is read today

- About 1,010 words, five sections: `Rule maintenance`, `Testing a rule change`,
  `PROVENANCE.md`, `RETROSPECTIVE.md`, `CLAUDE.web.md`.
- `CLAUDE.md` `Claude Code` makes the agent read it before editing `CLAUDE.md`,
  `CLAUDE.web.md`, `SKILLS.md`, `PROVENANCE.md` or a skill; `Retrospective` sends it here to
  process ledger entries. Each trigger loads the whole file, though each task needs one or two
  sections: a `SKILLS.md` edit needs none of `RETROSPECTIVE.md`'s ten bullets.

## Findings

### A. Less reading per task

1. **No entry point by task.** Nothing maps "editing X" to the sections that apply. An index
   at the top (task -> sections) lets the reader load only those, which is the lens's
   selective-loading pattern.
2. **`Testing a rule change` step 2 floods.** One line of about 1,000 characters mixes the tool,
   the injection hook, the preflight, the case count, the cost estimate, the `claude -p`
   fallback and its two conditions, the no-baseline case, and two research links. The runner
   facts already live in `docs/research/2026-11-16-ab-test-harness.md` and
   `docs/research/2026-11-27-test-runner-fidelity.md`; the step could keep the decision
   (which runner, when) and cite them for the rest.
   - Collides with two open tasks that rewrite this step: `plugin-eval-fidelity-gap` and
     `runner-rules-real-sessions`. Rewrite it inside one of them, or after them, not twice.
3. **The governed-file list exists twice and already drifts.** The intro of `CONTRIBUTING.md`
   lists `RETROSPECTIVE.md`; the `CLAUDE.md` rule that points here does not. One list,
   cited by the other (`prevent-drift`).
4. **Misplaced rule.** The last bullet of `CLAUDE.web.md` ("editing it, or an uploaded skill,
   refreshes `SKILLS.md`") is about skills: a reader editing a skill does not look in the
   `CLAUDE.web.md` section.
5. **Ambiguous scope note.** `Rule maintenance` lists `CLAUDE.md` sections with "(code only)"
   at the end: it reads as applying to `Retrospective` alone, or to both `Bootstrap` and
   `Retrospective`.

### B. Gaps

1. **No section for skills or `skills.txt`.** `CLAUDE.md` says this file governs skills, but
   the skill procedure lives in the `SKILLS.md` header and in `write-skill`; this file only
   cites them in passing. A short `Skills` section would say where each rule lives.
2. **The `skills.txt` core has no written criterion.** Owner decision of 2026-12-06 (PR#163):
   the core holds the skills `CLAUDE.md` and `CONTRIBUTING.md` cite, plus general coding skills;
   project-type skills go to each consumer's `skills.txt` (README step 5). Unwritten, the next
   session re-decides it. Note the consequence found the same day: this repo is its own
   consumer, so a skill out of the core is also gone from this repo's sessions
   (`write-hook`, `context-engineering`).
3. **Other gaps** to collect from the owner: what was missing in recent sessions.

### C. Ready `CONTRIBUTING.md` for `slim-claude-md`

`slim-claude-md` plans to move situational rules out of `CLAUDE.md` into documents it cites;
its candidates are `Bootstrap` and `Retrospective`.

1. `Retrospective`'s processing rules already live here (`RETROSPECTIVE.md` section): the
   filing rule could join them, with a one-line pointer left in `CLAUDE.md`.
2. `Bootstrap` governs session start, not contributing. Moving it here would widen the file's
   scope beyond "changes to this repo's own files". Owner question: one document per trigger
   (e.g. a session-start document), or `CONTRIBUTING.md` renamed in scope.
3. Whatever moves loads only when the citing rule fires. `CONTRIBUTING.md` requires an A/B test
   for a change to always-on behavior: the task records the test or the owner's waiver.
4. With the index of A1, each moved block becomes one more row, so A1 comes first.

## Order proposed

1. A1 index, A3 single list, A4 and A5 fixes, B1 `Skills` section, B2 core criterion.
2. C, decided with the owner and tied to `slim-claude-md`.
3. A2 inside the runner tasks.

Rules that apply to the rewrite itself (`CONTRIBUTING.md` `Rule maintenance`): each rule
survives with its meaning, every factual claim is re-verified, an independent review runs
before merging, and the `write-prompt` pass runs on each new wording.

## Loading `context-engineering` for the task

PR#163 took `context-engineering` out of the `skills.txt` core: sessions no longer install it.
The Skill roster freezes at session start, so a skill added mid-session is not invocable.

- **Any session (recommended):** read it from its repo, as `CLAUDE.md` `Bootstrap` 3 does for a
  failed install:
  ```
  git clone -q --depth 1 https://github.com/addyosmani/agent-skills <scratchpad>/agent-skills
  ```
  then read `skills/context-engineering/SKILL.md` there. The `references/` it cites sits next
  to it in that clone.
- **Skill tool access:** on the task branch, add the line
  `addyosmani/agent-skills context-engineering` to `skills.txt`, commit, push, then start a new
  session with that branch checked out (Claude Code on PC: `git switch <branch>` before
  `claude`). The `SessionStart` hook reads the checked-out `skills.txt`; a session that starts
  on another branch does not get the skill. `SKILLS.md` needs a row for it while the line is
  there (its push hook blocks otherwise). Remove the line and the row before merging: on
  `main`, the line would install the skill in every consumer.
