# port-retrospective-rules-casebook: Port this repo's ledger rules into casebook's log-rule-incident
- **Status:** ready
- **Cost:** medium
- **Gain:** high
- **Context:** owner, 2026-12-17: the `Retrospective` rules go to NormandErwan/claude-casebook, where `log-rule-incident` 0.7.2 (plugin `casebook`) already files a row, records a rule change, processes entries and runs a maintenance pass. Differences with this repo: ledgers at `casebook/retrospective.md` and `casebook/provenance.md` vs root `RETROSPECTIVE.md` and `PROVENANCE.md`; an `evidence` column this repo's rows lack; no `test-run` event; `CONTRIBUTING.md` `RETROSPECTIVE.md` rules it lacks (cite the other rows on the same subject, take every attached repository's ledger together, one occurrence needing an A/B -> `no change` until it recurs). Its evals (`correction-files-row`, `control-no-correction`) were never scored (casebook `BACKLOG.md`).
- **Next:** attach casebook with push access, list what `CONTRIBUTING.md` `RETROSPECTIVE.md` and the `CLAUDE.md` row format hold that `log-rule-incident` lacks, and propose to the owner: port each to the skill or keep it here; keep root ledger paths (a skill setting) or move the ledgers.
- **Done when:**
  - [ ] the owner's choices are applied in a casebook PR, `log-rule-incident` version bumped and its evals scored
  - [ ] `log-rule-incident` is in this repo's `skills.txt` and `SKILLS.md`
- **Out of scope:** changing `CLAUDE.md` (task `adopt-log-rule-incident`).
