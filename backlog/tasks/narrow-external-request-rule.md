# narrow-external-request-rule: Drop the part of the external-request rule that Claude Code now does itself
- **Status:** ready
- **Cost:** medium
- **Gain:** low
- **Context:** owner ticked it in NormandErwan/Claude#179 (Claude watch, week of 2026-12-14). Since Claude Code [2.1.346](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md#21346), when the network settings block a site, Claude can use an allowed official source for the same thing or ask to allow the site. `CLAUDE.md` `Behavior` "External request fails" has a branch "Another source covers the need -> say so in one line" that may now repeat this. That rule also covers non-2xx answers, which the changelog entry does not mention.
- **Next:** in a cloud session, ask for a fact whose usual host is blocked and has an allowed official alternative; note whether the reply names the source used without the rule.
- **Done when:**
  - [ ] the built-in fallback names its source -> the branch is dropped or limited to non-2xx answers, in `CLAUDE.md` and `CLAUDE.web.md`, with its test or the owner's waiver in `PROVENANCE.md`; it does not -> the rule stays and this task closes
  - [ ] the `[BLOCKED] <url> - <status>` report is kept in both cases
