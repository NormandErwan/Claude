# skills-publication-criterion: Write down when a skill is published
- **Status:** ready
- **Cost:** low
- **Gain:** high
- **Context:** owner, 2026-12-17: publish on both channels (the plugin marketplace of this repo and claude.ai), once a skill's evals are complete. `README.md` says "a skill whose evals pass is also published as a plugin" but sets no threshold; only `write-documents` is listed. `SKILLS.md` tracks claude.ai (`Web`) only. Evals today: `write-documents` (14 cases + trigger), `write-guide` (pressure + trigger set), `write-french` (`evidence.md` only); none for `guide-decision`, `guide-purchase`, `verify-sources`, `token-codebase-exploration`, `token-file-ops`. `handoff` and `search-first` are forks of outside repositories (`SKILLS.md`); only `search-first` ships a `LICENSE`. Runner: `plugin-eval-fidelity-gap` found `claude plugin eval` agreeing with real cloud sessions on dated-notes P3 and N4 (6/6 and 4/4) where `claude -p` was the outlier (0/6); one case pair only. Owner, 2026-12-21: split this task in three (this one, `skills-md-plugin-column`, `publication-owner-decisions`); one plan per skill (`ship-<skill>`) replaces one task per skill.
- **Next:** draft "complete evals" (trigger cases with should-not-fire controls, one behaviour case per rule of the skill, baseline arm, runs per arm, pass rate, results in `evidence.md`) from `write-documents`' set and casebook's `EVALS.md`; propose it to the owner with the cost per skill from `write-documents`' runs.
- **Done when:**
  - [ ] the owner's threshold is in `README.md` `Installing a skill as a plugin` (or `CONTRIBUTING.md` `Skills`, the owner choosing)
  - [ ] it names `claude plugin eval` as the runner of a skill's eval set, with the limit above stated
- **Out of scope:** writing a skill's evals (its `ship-<skill>` plan).
