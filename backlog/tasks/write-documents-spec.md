# write-documents-spec: Write the write-documents spec from its evals and incidents
- **Status:** ready
- **Cost:** low
- **Gain:** high
- **Context:** first step of plan `ship-write-documents` (owner, 2026-12-21). The template and its extra sections are those of NormandErwan/claude-casebook `CLAUDE.md` Layout (`spec-driven-development`, plus `Assumptions`, `Requirements` with id, evidence and status, `Known incidents`); the worked example is the one its `CONTRIBUTING.md` names ("Writing a plugin's spec"). Inputs: `skills/write-documents/SKILL.md`, `evidence.md`, the cases under `evals/`, the `RETROSPECTIVE.md` rows naming `write-documents`, and the open tasks of the plan.
- **Next:** draft `skills/write-documents/SPEC.md` with `spec-driven-development`, one requirement per rule, each mapped to its case or marked uncovered; stop for the owner's review.
- **Done when:**
  - [ ] `SPEC.md` is merged after the owner's review
  - [ ] each requirement without a case or a passing result has a task in `ship-write-documents`
- **Out of scope:** changing the skill's rules.
