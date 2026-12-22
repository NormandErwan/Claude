# wd-state-implicit-result: Make a condensed section state what a setting leaves working
- **Status:** needs owner: whether the skill should state a result its source only implies
- **Cost:** medium
- **Gain:** low
- **Context:** option A of `wd-repo-rule-priority`, deferred by the owner on 2026-12-11 in favour of fixing the source. A source can leave a setting's effect implicit (t12: which images stay published once `publishResources: false` is set). No run states it from that source, with or without the skill. Stating it means adding a claim the source does not make, against `provenance`. Two close wordings already failed (`evidence.md`, "Repository rules that cut, 1.3.0"). Filed on [PR #174](https://github.com/NormandErwan/Claude/pull/174), moved here with the backlog migration.
- **Next:** with the owner, decide whether the skill should state an implied result at all, then write one case where the source implies it and grade the result's presence (t12's 1.2.2 `published-images` grader in git history is a starting point).
- **Done when:**
  - [ ] the case passes 2 of 2 with the skill, the baseline result is recorded in `evidence.md`, and t6, t9-t12, t14 show no regression
  - [ ] `version` bumped and `SKILLS.md` updated per its header
