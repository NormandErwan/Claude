# wd-side-document-trigger: Find why write-documents does not load for a document written as a side step
- **Status:** ready
- **Cost:** medium
- **Gain:** high
- **Context:** `RETROSPECTIVE.md` 2026-12-07 skill-gap (a README section written as one step of a code task, skill not loaded in 6 sessions; description extended in 1.1.4, NormandErwan/Claude#167) and 2026-12-09 fact-corrected (eval results written into `evidence.md` stated more than the runs showed; the skill was not loaded, so `provenance` and `outside-reviewer` did not apply). Same class: a document written in passing during another task. Owner, 2026-12-11: `find-cause` first, in plan `rules-fire-reliably`, rather than another description edit.
- **Next:** run `find-cause` on the two rows (origin sessions not checkable here: work from the rows and the 1.1.4 trigger cases).
- **Done when:**
  - [ ] `find-cause` trace recorded in the 2026-12-09 row
  - [ ] a trigger case for recording test results in `evidence.md` is in `skills/write-documents/evals/trigger/` and its result in `evidence.md`
  - [ ] a fix proposed with its measure, or the owner's reason to leave it
