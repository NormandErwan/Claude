# upload-after-evals: Upload a skill to claude.ai only once it meets the publication threshold
- **Status:** ready
- **Cost:** low
- **Gain:** medium
- **Context:** `CONTRIBUTING.md` `Publication threshold` (2026-12-23) publishes a skill once its eval set passes. `SKILLS.md` `Procedure` 2-3 still asks for a version bump and a zip at each change of an uploaded skill, and `.claude/hooks/check-skills.sh` (check 3) blocks the push until `Sent version` and `Sent tree` match: a rule change cannot wait on a branch for its grouped eval run.
- **Next:** give the owner the options: check 3 applies to pushes to `main` only, or `SKILLS.md` records a version as pending its evals.
- **Done when:**
  - [ ] `SKILLS.md` `Procedure` sends a zip only for a version that meets the threshold
  - [ ] an unsent version can be pushed on a branch, with a case in `.claude/hooks/test-check-skills.sh`
- **Out of scope:** skills already uploaded below the threshold (`publication-owner-decisions`).
