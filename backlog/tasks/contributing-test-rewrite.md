# contributing-test-rewrite: Rewrite the rule-testing procedure from the research
- **Status:** ready
- **Cost:** low
- **Gain:** high
- **Context:** `CONTRIBUTING.md` "Testing a rule change" requires an A/B test for always-on behavior and for rules gating push, PR or deletion; 7 of the 8 `PROVENANCE.md` rows since 2026-12-11 record that the owner waived it. `RETROSPECTIVE.md` row 2026-12-19 new-preference proposes an observation by default. An observation only counts once judged: 13 `test-run` rows still read `proposed` (task `judge-due-observations`).
- **Next:** draft the new section from the proposal of `docs/research/2026-12-19-rule-test-practice.md`, with its critical analysis (`CONTRIBUTING.md` Rule maintenance), for the owner.
- **Done when:**
  - [ ] `CONTRIBUTING.md` carries the wording the owner chose, and the 2026-12-19 new-preference row reads `applied - PR#<n>`
  - [ ] tasks `plugin-eval-fidelity-gap`, `runner-rules-real-sessions` and `test-agents-delegation-rule` are each kept, re-scoped or dropped by the owner
- **Out of scope:** the skill testing procedure.
