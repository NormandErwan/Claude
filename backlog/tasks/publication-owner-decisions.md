# publication-owner-decisions: Decide which skills below the threshold stay published
- **Status:** ready
- **Cost:** low
- **Gain:** medium
- **Context:** split from `skills-publication-criterion` (owner, 2026-12-21). `handoff` and `search-first` are forks of outside repositories (`SKILLS.md`); only `search-first` ships a `LICENSE`. Uploaded to claude.ai with no complete eval set today: `guide-decision`, `guide-purchase`, `verify-sources`, `write-french`. `write-documents` is on both channels below the threshold too: t12 fails (`skills/write-documents/evidence.md`, 1.2.0; regraded in PR#174, still failing), not recorded as an accepted limit. Threshold: `docs/publication-threshold.md`. `SKILLS.md` `Procedure` 3 lets these four and `handoff` be sent without it until this task settles them (owner, 2026-12-23): update or remove that exception with the decisions.
- **Next:** with the threshold written, list each skill against it and give the owner the decisions below, with the evidence for each.
- **Done when:**
  - [ ] the owner decided whether forks are published, with the reason
  - [ ] for each uploaded skill below the threshold, the owner decided: kept while its evals are written, or withdrawn
