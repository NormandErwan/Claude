# local-ledger-pull-hook: Stop local ledger rows from silently blocking the global pull hook
- **Status:** blocked: needs a local Claude Code session on the machine that holds `~/.claude`
- **Cost:** low
- **Gain:** high
- **Context:** `RETROSPECTIVE.md` row 2026-11-26 (skill-gap): on the owner's machine, `~/.claude` is a clone of this repo that a `SessionStart` hook updates with `git pull` (rebase, autostash). Ledger rows appended there stayed uncommitted; an upstream change to the ledger's end made the autostash pop conflict, the file stayed unmerged, and every later pull failed silently for 4 days (568027c committed the rows). The hook is in no repository a cloud session can read. Owner, 2026-12-01: to be worked in a local Claude Code session.
- **Next:** in a local session, read the hook in `~/.claude/settings.json`, then make it report a pull blocked by an unmerged file, and commit and push local ledger rows instead of leaving them in the working tree.
- **Done when:**
  - [ ] a pull blocked by an unmerged file prints a message naming the file
  - [ ] ledger rows filed in `~/.claude` reach this repo's `main` without manual steps
  - [ ] the 2026-11-26 row reads `applied` (local change, not in a PR) or the decision taken
