# check-access-before-offering: Check that a session can make a change before offering it
- **Status:** ready
- **Cost:** high
- **Gain:** low
- **Context:** NormandErwan/claude-casebook `casebook/retrospective.md` row 2026-12-26 (tool-blocked), accepted by the owner on 2026-12-27: a session offered to change a repository's merge settings, the owner agreed, and the proxy refused the write (HTTP 403), so the change became an owner step after the go-ahead. Same class as the git tags of `RETROSPECTIVE.md` 2026-11-24 and 2026-12-13, which gave the `CLAUDE.md` `Claude Code` line "Step that pushes a git tag, in a cloud session". That line covers tags only. Always-on rule: an A/B test, or the owner's waiver as for that line (PR#194), which makes the cost low.
- **Next:** run `find-cause` on the three rows (why a line on tags did not cover the next case), then draft with `write-prompt` a rewording of the tag line that covers any change outside the files (tags, repository settings, secrets), rather than a second line. Ask the owner for the test or the waiver.
- **Done when:**
  - [ ] the line covers the class, with its test or waiver in its `PROVENANCE.md` row, or is left as is with the owner's reason
  - [ ] the casebook row has its outcome: the PR that carries the rule, or `no change` with the reason
