# drop-builtin-duplicates: Remove the instructions Claude Code now applies by itself
- **Objective:** 4-rule-testing
- **Goal:** the owner's sessions, in this repository and in those that sync its rules, follow no instruction that repeats a Claude Code built-in, and lose no protection when the built-in does not apply.
- **Done when:**
  - [ ] each instruction the Claude watch reports as built-in is dropped, reduced to what the built-in does not cover, or kept with the reason
- **Tasks:**
  - [ ] drop-read-claude-md-step
- **Decisions:** owner, 2026-12-25: the "Read and follow `.claude/CLAUDE.md`" block is reduced to a check for a file that did not load, not removed. Measured the same day with Claude Code 2.1.358, `claude -p --tools ""`: the hook-written file was in context 6/6 in a mock consumer (3 with no file before start, 3 with an older one: the new text loaded) and 1/1 in a NormandErwan/claude-casebook clone. Not tested in an interactive cloud session. The `CLAUDE.md` rule "External request fails" stays whole: the built-in fallback applies only when the network settings block a site, while the rule also covers a site's own errors.
