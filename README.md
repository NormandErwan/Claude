# Claude

[![checks](https://github.com/NormandErwan/Claude/actions/workflows/checks.yml/badge.svg)](https://github.com/NormandErwan/Claude/actions/workflows/checks.yml)

Natively-authored skills library for Claude Code.

The reusable part - the casebook method, `write-skill`, `write-hook`, `find-cause`,
`prevent-drift` and `backlog` - lives in
[NormandErwan/claude-casebook](https://github.com/NormandErwan/claude-casebook).

## Where a skill belongs

A skill of general scope belongs here (`NormandErwan/Claude`), English (see `CLAUDE.md`
`Claude Code`). A skill specific to one consumer repo belongs in that repo's own
`skills/` - its `SessionStart` hook never touches it. Every skill, its source, and
whether it is uploaded to claude.ai: `SKILLS.md`.

## Installing a skill as a plugin

A skill whose evals pass is also published as a plugin: `skills/<name>/.claude-plugin/plugin.json`,
listed in `.claude-plugin/marketplace.json`. CI tags each listed version `<name>--v<version>` on
`main` (job `tag` of `checks.yml`); never tag by hand. To install one:

```
/plugin marketplace add NormandErwan/Claude
/plugin install write-documents@normanderwan-claude
```

A plugin's `version` in `plugin.json` matches its `SKILL.md` (CI checks).

## Adding this repo to another project

Consumer repos pull this repo's `CLAUDE.md` and `skills/` fresh at every
session start via a `SessionStart` hook - no subtree, no submodule, no
manual sync. The same hook installs the skills in `skills.txt` (among them a core of
[`addyosmani/agent-skills`](https://github.com/addyosmani/agent-skills)) before
the first turn: a skill installed mid-session is never invocable, because the
roster froze at session start.

In the consumer repo:

1. Copy `templates/settings.json` to `.claude/settings.json` - wires the hook. Its
   `permissions.deny` drops the Artifacts connector's tools from the session context (about
   6,400 tokens, measured with `/context` on 2026-12-06): code sessions publish no pages. A repo
   set up before 2026-12-06 adds that `deny` line by hand: `settings.json` is not synced.
   Its `worktree.baseRef: "head"` starts a subagent's worktree from the session's `HEAD`, not
   the default branch; a repo set up before 2026-12-18 adds it by hand.
   Then add these `allow` and `ask` lists to its `permissions` block: the `CLAUDE.md` git rules cannot remove the
   CLI's prompt, only a permission rule can. Force pushes still prompt (`ask` beats `allow`).
   ```json
   "permissions": {
     "deny": ["mcp__claude-artifacts"],
     "allow": ["Bash(git add *)", "Bash(git switch -c *)", "Bash(git checkout -b *)", "Bash(git commit *)", "Bash(git push *)"],
     "ask": ["Bash(git push *--force*)", "Bash(git push -f *)", "Bash(git push * -f)", "Bash(git push * -f *)"]
   }
   ```
   A `+branch` refspec force-pushes with no flag and slips past `ask`: protect the trunk on
   GitHub too (see [Owner steps](#owner-steps)).
   Optionally deny more of what a cloud session loads but a code session rarely uses (about
   15,000 tokens together, estimated 2026-12-06). Keep `send_later` and `delete_trigger`: the
   [idle handoff](#idle-handoff) needs them. Connectors come from your claude.ai account: deny
   only those you have.
   ```json
   "deny": [
     "mcp__claude-artifacts",
     "mcp__claude-code-remote__create_environment",
     "mcp__claude-code-remote__update_environment",
     "mcp__claude-code-remote__switch_environment",
     "mcp__claude-code-remote__create_trigger",
     "mcp__claude-code-remote__update_trigger",
     "mcp__claude-code-remote__fire_trigger",
     "mcp__claude-code-remote__get_trigger",
     "mcp__claude-code-remote__list_triggers",
     "mcp__claude-code-remote__list_computer_folders",
     "mcp__claude-code-remote__request_computer_folder",
     "mcp__Claude_Docs",
     "mcp__PubMed",
     "mcp__Microsoft_Learn"
   ]
   ```
   Never driving one session from another: also deny `create_session`, `send_message`,
   `list_sessions`, `list_events`, `get_event`, `interrupt_session`, `archive_session`,
   `unarchive_session`, `set_session_title` and `set_session_tags` (same
   `mcp__claude-code-remote__` prefix). Keep `get_session`: it tells which model runs.
2. Copy `templates/hooks/session-start.sh` to `.claude/hooks/session-start.sh`
   (keep it executable) - clones this repo fresh each session, refreshes the
   generated files, then runs `templates/hooks/install-skills.sh` from
   that fresh clone, which installs the skills in `skills.txt`. Only the thin bootstrap is copied, so the installer
   updates itself afterwards without consumers re-copying anything. A repo set
   up before it existed needs this one re-copy to get the skills at all.
   The idle handoff is optional: see [Idle handoff](#idle-handoff). Without it, delete the
   `UserPromptSubmit` entry from the `.claude/settings.json` of step 1.
3. Add to `.gitignore` - the generated files are never committed:
   ```
   .claude/CLAUDE.md
   .claude/skills/
   ```
4. Add to the repo's own root `CLAUDE.md`:
   ```markdown
   ## Session Bootstrap

   `.claude/CLAUDE.md` and `.claude/skills/` are regenerated automatically at every session start by
   `.claude/hooks/session-start.sh`, which pulls them fresh from https://github.com/NormandErwan/Claude.
   They are never committed here (see `.gitignore`) - no manual sync step needed.

   BEFORE any response, plan or action:

   1. Read and follow `.claude/CLAUDE.md`.
      If the file cannot be read, stop and report the error before proceeding.
   ```
   Then add the project's own sections. They hold only what neither `.claude/CLAUDE.md` nor the
   consumer's README says:
   - `## Project`: what the project is, the command that checks a change (build, tests, lint),
     and where CI runs it.
     - `### Layout`: one line per directory or key file an agent edits; files never to edit
       (vendored code) say so.
     - `### Conventions`: the project's own rules, one per line, e.g. "new user-visible string ->
       a key in every `i18n/*.yaml`".

   Keep out rules this repo's `CLAUDE.md` already states (they load from `.claude/CLAUDE.md`),
   and user-facing facts the README states: name the README section instead of copying it.
   Example: [Blogpaper's `CLAUDE.md`](https://github.com/NormandErwan/blogpaper/blob/main/CLAUDE.md).

5. List the skills the project's type needs in a root `skills.txt` in the consumer repo, same format
   as this repo's (`<repo> <skill>...`, or `<repo> *` for every skill under its `skills/`; one upstream repo per line), gated on the consumer
   project's own stack. The hook installs them with this repo's, before the Skill roster
   freezes. They used to auto-trigger from this repo's `CLAUDE.md`, but most consumer projects
   never need any given one, so keeping them in the always-loaded file cost every session
   regardless of relevance (see `PROVENANCE.md`'s 2026-09-08 rows). Start the file with a
   comment saying the hook also installs this repo's own `skills.txt`, linked, so readers list
   only what the consumer adds:
   ```
   # Installed every session by the SessionStart hook: <upstream repo> <skill>...
   # The hook also installs every skill listed in NormandErwan/Claude's own skills.txt:
   # https://github.com/NormandErwan/Claude/blob/main/skills.txt - list here only what this repo adds.
   ```

   This repo's `skills.txt` holds only the core every consumer needs. Pick the rest from this
   table:

   | Need | `skills.txt` line |
   |---|---|
   | Web UI, accessibility | `addyosmani/agent-skills frontend-ui-engineering accessibility-engineering browser-testing-with-devtools` (the last one needs the chrome-devtools MCP server) |
   | Speed, Core Web Vitals | `addyosmani/agent-skills performance-optimization` |
   | APIs, module boundaries | `addyosmani/agent-skills api-and-interface-design` |
   | CI, deployment, production | `addyosmani/agent-skills ci-cd-and-automation shipping-and-launch observability-and-instrumentation` |
   | Removing or migrating a system | `addyosmani/agent-skills deprecation-and-migration` |
   | A written quality bar (`CONSTRAINTS.md`) | `addyosmani/agent-skills constraint-driven-development` |
   | Claude Code hooks | `NormandErwan/claude-casebook write-hook` |
   | Research notes in the repo, plan grilling | `mattpocock/skills research grilling` |
   | .NET/C#/Blazor work | `aaronontheweb/dotnet-skills <skill>...` - name the skills you need (e.g. `modern-csharp-coding-standards efcore-patterns`; the name is the one in its `SKILL.md`, not its folder), a line with no skill name is skipped |
   | Web/frontend design work | `anthropics/skills frontend-design`, `arvindrk/extract-design-system extract-design-system` and `vercel-labs/agent-skills web-design-guidelines` |
   | Test design with 3+ combinable parameters | `omkamal/pypict-claude-skill pict-test-designer` |
   | Parallel/sub-agent orchestration | `obra/superpowers dispatching-parallel-agents subagent-driven-development` |
   | Home Assistant config editing | `homeassistant-ai/skills home-assistant-best-practices` |

6. Optionally copy `.github/workflows/label-merge-conflict.yml` to the same path: it labels and
   comments on a PR that conflicts with its base. GitHub runs no `pull_request` workflow on a
   conflicted PR, so its checks stay at zero; the comment says why and wakes a cloud session
   subscribed to the PR. Not self-updating: re-copy it when it changes.

`.claude/settings.json`, `.claude/hooks/session-start.sh`, `.claude/hooks/idle-handoff.sh` and
`.github/workflows/label-merge-conflict.yml` are the whole consumer-side infra - nothing else from this repo belongs there. This
repo's own `README.md`, `CLAUDE.web.md`, and `SKILLS.md` stay here only
(`CLAUDE.web.md` and the skills `SKILLS.md` marks `Web` are uploaded by hand to claude.ai).

See `NormandErwan/Accounts` for a working example.

### Owner steps

GitHub settings an agent cannot change: hand them to the repository owner at the end of a setup.

1. Protect the trunk: a branch ruleset targeting it, with "Restrict deletions" and "Block
   force pushes" on ([how to create one](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository)).
   Check: `git push --force` to the trunk is rejected. Undo: delete the ruleset.
2. Settings > General > Pull Requests > tick "Automatically delete head branches".
   Check: a merged PR's branch disappears. Undo: untick it.

## Idle handoff

A cloud session left alone for 50 minutes writes a handoff and sends it to you, so the work
survives the container being reclaimed. Cloud sessions only: the hook is silent elsewhere.
Optional: it is your personal automation, so enable it only in a repository no other
contributor works in.

Design and limits:
[`docs/research/2026-11-23-idle-handoff-hook.md`](docs/research/2026-11-23-idle-handoff-hook.md).

To enable it in another repo:

1. Copy `templates/hooks/idle-handoff.sh` to `.claude/hooks/idle-handoff.sh`, executable. Not
   self-updating: re-copy it when it changes.
2. Keep the `UserPromptSubmit` entry of `templates/settings.json` in `.claude/settings.json`.
3. Keep the `Cloud idle timer` rule of `CLAUDE.md` loaded (step 4 above does it). Without it, Claude
   ignores the hook's reminder.
