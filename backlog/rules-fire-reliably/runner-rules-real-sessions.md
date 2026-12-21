# runner-rules-real-sessions: Make real sessions the reference in the test procedures
- **Status:** ready
- **Blocked by:** plugin-eval-fidelity-gap
- **Cost:** low
- **Gain:** medium
- **Context:** `docs/research/2026-11-27-test-runner-fidelity.md`: `claude -p` was the reference
  for real-session behavior in `CONTRIBUTING.md` step 2, casebook `test-rule-change` and
  `write-skill`, and disagreed with real sessions on dated-notes P3 and N4. Owner, 2026-11-27: ideally
  yes, but weigh the cost (real sessions $0.19-0.27 each, graded by hand); wait for the cause.
- **Next:** with the cause known, draft the change (which runner is the default, when a check
  against 2-3 real sessions is required) with its cost per test, for the owner.
- **Done when:**
  - [ ] the owner chose the procedure, and `CONTRIBUTING.md` and the casebook files say the same
- **Out of scope:** re-running past tests.
