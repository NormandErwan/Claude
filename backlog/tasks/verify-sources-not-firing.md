# verify-sources-not-firing: Find why verify-sources does not fire on unverified claims
- **Status:** blocked: budget. Owner, 2026-12-17: merge PR#147 without rule A, run the A/B later (plan 1: S2 + control, about $7; plan 2: also repair S5, about $14)
- **Blocked by:** plugin-eval-fidelity-gap
- **Cost:** high
- **Gain:** high
- **Context:** `find-cause` done 2026-11-26: the trigger is the writer's own belief that a claim is
  unverified (`docs/research/2026-11-26-verify-sources-not-firing.md`). Owner chose countermeasures
  A (`Behavior` sub-bullet, drafted on PR#147) and C (verify-sources 1.6.0 description, drafted in
  `docs/evidence/verify-sources-gate/draft-skill/`). Pilots and their findings: the note's "A/B
  pilots" section. Owner paused the task on 2026-11-26 before the scored run; handoff in PR#147's
  description. NormandErwan/Intelligence 2026-11-21 row not checked (repository not attached).
  Rule A's tested wording: `docs/evidence/verify-sources-gate/rule-a.md` (removed from `CLAUDE.md`
  and `CLAUDE.web.md` until the A/B holds).
  Added 2026-12-11: `RETROSPECTIVE.md` 2026-12-10 fact-corrected (claude.ai UI steps given from docs
  that describe objects created in the UI, for one created by API; the skill's "source must support
  the exact claim" covers it).
  Added 2026-12-18: `RETROSPECTIVE.md` 2026-12-14 fact-corrected (a failure cause stated from one
  404 on a guessed image tag; "A blocked route is not a blocked source" covers it) and 2026-12-18
  fact-corrected (a doc summary restated as a tool's default against the tool's description in
  context; "A source includes any document already in context" covers it).
- **Next:** once the owner funds the A/B, with plan 1 or 2: tighten the S2 grader and check it on the two pilot
  replies quoted in the note; then the scored run with `ab-test-instructions.py run` (`--scaffold
  --allow-tools Bash Edit Write WebSearch WebFetch`, arms rebuilt under the gitignored `arms/`).
- **Ruled out:**
  - S5 case on `main`'s `CLAUDE.md` -> contaminated (the drift rule it asks to write is already
    injected) and no reproduction in 1 judged base run, research note "A/B pilots"
  - `preflight` as the pilot to read -> deletes the trace, $1 cap skipped the S5 judge, same section
- **Done when:**
  - [x] `find-cause` trace recorded in the four rows
  - [ ] a fix proposed with its measure, or the owner's reason to leave it
  - [ ] if the A/B holds: rule A in `CLAUDE.md` and `CLAUDE.web.md` with its `PROVENANCE.md` row,
    verify-sources 1.6.0 moved into `skills/` with its zip sent (`SKILLS.md` steps 2-3)
