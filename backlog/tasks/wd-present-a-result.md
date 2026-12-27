# wd-present-a-result: Test how write-documents presents a result or a tool to a newcomer
- **Status:** ready
- **Blocked by:** write-documents-spec
- **Cost:** medium
- **Gain:** medium
- **Context:** four rows of NormandErwan/claude-casebook `casebook/retrospective.md`, 2026-12-27, accepted by the owner that day. All four come from one study and its README section (casebook #114 and #116), so a rule drawn from them may fit that case only: each needs a case that fails first.
  1. A report on a tool lists its limits, and not what the work taught or when to use it.
  2. An explanation gives its figures before the question they answer. The owner prefers the question, an example, the result, then what to remember.
  3. A README section repeats the tables of the fuller page it links to.
  4. A README presents a tool by findings about it, and never shows what using it gives back.
- **Next:** for each point, check what the skill already asks (nothing found for 1, `examples` for 2, `nothing-extra` for 3, `answer-first` for 4), then write one case and run it with the current version.
- **Done when:**
  - [ ] each point has a case with its result in `skills/write-documents/evidence.md`
  - [ ] a point whose case fails has its rule changed and the case passing; one whose case passes has no new rule
  - [ ] the four casebook rows have their outcome
- **Out of scope:** points 1 to 4 for chat replies.
