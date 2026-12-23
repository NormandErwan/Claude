# plugin-eval-fidelity-gap: Find which test runner matches real sessions
- **Status:** ready
- **Cost:** high
- **Gain:** high
- **Context:** `CONTRIBUTING.md` makes `test-rule-change.py` (`claude plugin eval`, `CLAUDE.md`
  injected by a hook) the default runner for rule tests. 2026-11-27, same day, version, model and
  rule: dated-notes P3 and N4 pass 6/6 under `plugin eval`, 0/6 under `claude -p`, 4/4 in real
  cloud sessions started with `create_session`, 4/4 again on the exact `claude -p` workspace
  (`docs/evidence/dated-notes/ab-2026-11-27/README.md`): `claude -p`, the fallback `CONTRIBUTING.md`
  keeps for a real `CLAUDE.md`'s framing, is the outlier, from how `run.sh` launches it. First calibration (2026-11-16,
  `docs/evidence/ab-harness-calibration/`) left an unexplained 17/30 vs 23/30. Candidates: the cloud
  system prompt the `claude -p` child inherits (scratchpad, `SendUserFile`), absent in `plugin eval`;
  the hook-injected framing of `CLAUDE.md`. Results resting on `plugin eval`: drift rule 10/10
  (`PROVENANCE.md` 2026-11-22 Behavior row). Synthesis: `docs/research/2026-11-27-test-runner-fidelity.md`. Owner, 2026-12-21: `contributing-test-rewrite` keeps, re-scopes or drops this task; the runner of skill evals is settled apart, in `CONTRIBUTING.md` `Publication threshold`.
- **Next:** rerun P3 under `claude -p` dropping one `run.sh` difference at a time (fresh
  `CLAUDE_CONFIG_DIR`, unset session variables, `--allowedTools`/`acceptEdits`); then one drift case
  in real sessions vs `plugin eval`.
- **Done when:**
  - [ ] the runner whose results match real sessions on these cases named, with its runs
  - [ ] once the `run.sh` difference that flips P3 is found: a draft issue for anthropics/claude-code
    (minimal repro on the dated-notes fixture, nothing personal) handed to the owner to file
  - [ ] `CONTRIBUTING.md`'s runner choice kept or changed by the owner, and the drift rule's result
    re-checked if the cause bears on it
