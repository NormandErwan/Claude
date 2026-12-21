# audit-claude-md: Audit CLAUDE.md with prompt-audit before slimming it
- **Status:** ready
- **Cost:** low
- **Gain:** medium
- **Context:** NormandErwan/claude-casebook task `reconcile-persuasion-unhobbling` asked to run `prompt-audit` (anthropics/skills, from [Unhobbling agent harnesses](https://claude.dev/blog/unhobbling-agent-harnesses), 2026-12-08) on this repo's `CLAUDE.md`; moved here on 2026-12-21 (owner) so that one task audits this file before `slim-claude-md` decides what moves out. No incident: a request from the 2026-12-10 Claude watch.
- **Next:** run `prompt-audit` on `CLAUDE.md` and list each finding with the rule it targets.
- **Done when:**
  - [ ] each kept finding is a `RETROSPECTIVE.md` row, or an input listed in `slim-claude-md`'s `Context`
