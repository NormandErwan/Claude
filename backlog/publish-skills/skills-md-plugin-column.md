# skills-md-plugin-column: Track the plugin channel in SKILLS.md
- **Status:** ready
- **Cost:** low
- **Gain:** medium
- **Context:** split from `skills-publication-criterion` (owner, 2026-12-21). `SKILLS.md` tracks claude.ai (`Web`) only; `.claude-plugin/marketplace.json` lists `write-documents` alone.
- **Next:** add a `Plugin` column to `SKILLS.md` and a check in `.claude/hooks/check-skills.sh` that it matches `marketplace.json`.
- **Done when:**
  - [ ] `SKILLS.md` has a `Plugin` column, checked against `marketplace.json` by `.claude/hooks/check-skills.sh`
  - [ ] `.claude/hooks/test-check-skills.sh` has a case for a mismatch
