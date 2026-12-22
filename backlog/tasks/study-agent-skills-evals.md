# study-agent-skills-evals: Compare the repo's test procedure with addyosmani/agent-skills
- **Status:** ready
- **Cost:** medium
- **Gain:** medium
- **Context:** owner, 2026-11-28, during the `write-documents` benchmark (PR #155). `addyosmani/agent-skills` `evals/README.md` runs three tiers: structural checks in CI; deterministic trigger and routing evals with a TF-IDF description ranker (`run-evals.js --min-rank1 95`); on-demand behavioral evals, a headless `claude` executor in a throwaway git repo graded against `expectations[]` on the stream-json trace, plus `claude plugin eval` cases under `evals/plugin/` with and without the plugin. Its write-ups pin `claude-opus-5-5`. Read only through its README rendering, not its scripts. Owner decision, same day: Sonnet for exploratory runs, Opus for the runs that decide a criterion.
- **Next:** read `evals/README.md`, `run-evals.js` and one `evals/plugin/` case of `addyosmani/agent-skills`, then list what `CONTRIBUTING.md`'s test procedure and `docs/research/2026-11-16-ab-test-harness.md` lack or do differently.
- **Done when:**
  - [ ] a dated research file compares the two procedures, tier by tier, with sources
  - [ ] each idea worth adopting is either applied in a PR or filed as its own task
- **Out of scope:** the runner-fidelity question, task `plugin-eval-fidelity-gap`.
