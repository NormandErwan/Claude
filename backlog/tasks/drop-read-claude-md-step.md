# drop-read-claude-md-step: Drop the "Read and follow" bootstrap step if the hook-written CLAUDE.md now loads by itself
- **Status:** ready
- **Cost:** low
- **Gain:** medium
- **Context:** owner ticked it in NormandErwan/Claude#179 (Claude watch, week of 2026-12-14). Claude Code [2.1.345](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md#21345) fixes a `CLAUDE.md` created by a `SessionStart` hook not being read. `templates/hooks/session-start.sh` writes such a file, `.claude/CLAUDE.md`, at every start; `README.md` "Adding this repo to another project" step 4 makes each consumer's root `CLAUDE.md` tell the agent to read it. The hook runs only when the session starts inside one repository: with several attached, the file is absent and the step's "stop and report" clause is what reveals it.
- **Next:** in a fresh cloud session of one consumer (Claude Code 2.1.345 or later), check whether the text of `.claude/CLAUDE.md` is in context before any file read.
- **Done when:**
  - [ ] the result is recorded with the Claude Code version and the consumer tested
  - [ ] it loads -> the "Read and follow `.claude/CLAUDE.md`" block is gone from `README.md` step 4, or reduced to what reports a missing file; it does not -> the block stays and this task closes
  - [ ] it loads -> the same step has a follow-up task in each consumer that has it: NormandErwan/claude-casebook (`CLAUDE.md` "Session bootstrap") and NormandErwan/Intelligence ("Démarrage de session"; not checked when this task was filed, the repository was not accessible)
