# drop-builtin-duplicates: Remove the instructions Claude Code now applies by itself
- **Goal:** the owner's sessions, in this repository and in those that sync its rules, follow no instruction that repeats a Claude Code built-in, and lose no protection when the built-in does not apply.
- **Done when:**
  - [ ] each instruction the Claude watch reports as built-in is dropped, reduced to what the built-in does not cover, or kept with the reason
- **Tasks:**
  - [ ] drop-read-claude-md-step
  - [ ] narrow-external-request-rule
- **Open questions:** owner to confirm this framing and the plan's `Objective`, then to choose per task:
  - `drop-read-claude-md-step`: remove the block, or reduce it to a missing-file check. Measured 2026-12-25 with Claude Code 2.1.358, `claude -p --tools ""`: the hook-written `.claude/CLAUDE.md` was in context 6/6 in a mock consumer (3 with no file before start, 3 with an older one: the new text loaded) and 1/1 in a NormandErwan/claude-casebook clone. Not tested in an interactive cloud session.
  - `narrow-external-request-rule`: run the test, or drop the task. The built-in applies only when the network settings block a site, so its test needs a restricted environment ("Default", not "Complet"); the rule's branch comes from a 2026-08-24 `RETROSPECTIVE.md` row and also covers a site's own errors.
