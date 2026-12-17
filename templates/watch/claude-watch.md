# Claude practice watch - instructions for the scheduled session

A scheduled cloud session runs these steps once a week (Monday morning, Paris time) and opens
one GitHub issue for the owner. The session may hold earlier editions in its context: take
state from the issues (footer, boxes, comments), never from memory of an earlier run. Research behind the source list:
`docs/research/2026-12-09-claude-practice-watch-sources.md`.

## Goal

Surface community practices the owner would otherwise miss, each tied to what it could change
in one of these repositories:

- `NormandErwan/Claude`: library of Claude Code skills, `SessionStart` hooks that sync skills
  into consumer repos, `CLAUDE.md` rule writing, skill A/B evals, plugin marketplace,
  retrospective and backlog process, cloud sessions on claude.ai/code.
- `NormandErwan/claude-casebook`: the reusable method - `write-skill`, `write-hook`,
  `find-cause`, `prevent-drift`, `backlog`, rule-change testing.
- `NormandErwan/Intelligence`: personal markdown knowledge base kept by Claude Code sessions
  (capture skill, agent memory, pages read on phone).

Out of scope: general AI news, apps merely built with Claude, business announcements, domain
skills (video, icons, finance) unless their method transfers to the repos above.

## Mode

- The prompt contains `DRY RUN` -> do every read step, write the issue body to the path the
  prompt gives, and stop. No issue, comment, label, branch or push.
- Otherwise -> live run, all steps.

## Steps

1. **Repositories.** `NormandErwan/Claude`, `NormandErwan/claude-casebook` and
   `NormandErwan/Intelligence` are all needed: every `->` line must be checked against the files
   it names.
   - A repo missing from the working directory -> attach it with `add_repo` (access `push`),
     then clone it.
   - A repo already cloned -> `git pull` its default branch; no `add_repo`.
   - Use `gh api` only: `gh issue` and `gh pr` are refused in cloud sessions.
2. **Previous editions.** `gh api 'repos/NormandErwan/Claude/issues?labels=claude-watch&state=all&per_page=3'`.
   - Read the footer of the newest one (see "Footer"). Cutoff = its `cutoff`; none -> now minus
     7 days.
   - Apply its `notes_for_next_edition` to this run (queries, sources, selection).
   - An issue titled for this run's week already exists -> stop: this run is a duplicate.
   - Skip every URL listed in the last 3 footers, unless the item has a stated delta (new
     version, breaking change).
3. **Owner input on the previous open edition** (live run only; in a dry run, list what would
   happen):
   - Each checked box `- [x]` -> one backlog task in the repo the item names, written with the
     `backlog` skill, on a branch `chore/watch-backlog-<YYYY-MM-DD>`, one pull request per repo.
     - A task already covers the item's topic -> extend that task instead of adding one.
     - The task serves the `Goal` of a plan in that repo's backlog -> add its id to that plan's
       `Tasks` list. No plan's goal fits -> leave it unplanned; never widen a plan's goal to
       fit it.
     - The pull request body and the closing comment give, per item, the task id and its plan
       or `unplanned`.
   - Each URL the owner posted in a comment (LinkedIn or other) -> treat it as a candidate for
     this edition (step 5).
   - Close it with a comment listing where each checked item went (PR links).
4. **Collect** items published after the cutoff:

   | Source | How | Use |
   |---|---|---|
   | Claude Code changelog | `https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md`, entries above the footer's `claude_code_version` (no footer -> versions published after the cutoff, dates from `time` in `https://registry.npmjs.org/@anthropic-ai/claude-code`) | Features and breaking changes about skills, hooks, `CLAUDE.md`, plugins, subagents, settings, cloud sessions |
   | claude.dev blog | `https://claude.dev/rss.xml` | High priority: Anthropic practitioners on Claude Code practice |
   | Platform release notes | `https://platform.claude.com/docs/en/release-notes/overview` | Breaking changes only |
   | Model deprecations | `https://platform.claude.com/docs/en/about-claude/model-deprecations`; sha256 of the table's rows, one line per row, cells stripped and joined by `|`; compare with the footer's | Breaking changes only |
   | Anthropic engineering blog | `https://raw.githubusercontent.com/Olshansk/rss-feeds/main/feeds/feed_anthropic_engineering.xml` | High priority |
   | Simon Willison | `https://simonwillison.net/tags/skills.atom`, `https://simonwillison.net/tags/claude-code.atom` | Keep method posts, drop app demos |
   | claude.com blog | `https://claude.com/blog/rss.xml` | Keep practice posts, drop business ones |
   | Claude Code Daily Digest | `https://buttondown.com/jpazminob/rss` | Lead only: cite the primary source it points to, never the digest |
   | Hacker News | `https://hn.algolia.com/api/v1/search_by_date` with `--data-urlencode` for `query` in `agent skills`, `CLAUDE.md`, `claude code hooks`; `tags=story`, `numericFilters=points>30,created_at_i>CUTOFF` | Method posts |
   | GitHub | `gh api -X GET search/repositories` with `q` in `"CLAUDE.md" in:readme,description created:>DATE stars:>30`, `skill eval in:readme,description created:>DATE stars:>30`, `claude code hooks in:readme,description created:>DATE stars:>30` | Meta-tools and methods, not domain skills |
   | Agent Skills spec, official skills | `git clone --filter=blob:none --no-checkout --depth 50` of `agentskills/agentskills` and `anthropics/skills`, then `git log --since=CUTOFF` | Changes to the `SKILL.md` format or to official skills |

   A source fails (non-2xx, blocked, unparsable) -> go on, and name it in the issue's
   "Unavailable sources" line with its status.
5. **Select** at most 10 practice items. Keep an item only if you can name the repo it touches
   and the concrete change it suggests there. Open each kept item's primary page before writing
   its summary: never summarize from a feed title.
6. **Breaking changes.** List only changes that can break or obsolete something in the repos
   above: a model retired or changing behavior, a hook or skill format change, a setting
   removed. None -> write the line `No breaking change this week.`
7. **Write** the issue (schema below), in English. Live run -> create the label `claude-watch` if
   missing, then `gh api repos/NormandErwan/Claude/issues -f title=... -f body=... -f 'labels[]=claude-watch'`.

## Issue schema

Title: `Claude watch - week of <YYYY-MM-DD>`, the Monday of the run's ISO week.

Body, in this order:

1. One line: period covered (`<cutoff> to <now>`, dates only), then `<N> practices, <M> breaking changes`.
2. `## Practices` - one checkbox entry per item, best first.
3. `## Breaking changes` - entries in the same format, or `No breaking change this week.`
4. `## How to use` - two lines: tick what to keep, it becomes a backlog task at the
   next run; paste in a comment any link (LinkedIn included) to analyse next week.
5. `Unavailable sources: ...` - only if a source failed.
6. The footer.

Entry format - each field required:

```
- [ ] **<short title>** - <source name>, <YYYY-MM-DD>
  <What it is, 1-2 sentences.>
  -> `<repo short name>`: <the concrete change it suggests there, 1 sentence>
  <primary URL>
```

Primary URL of a changelog entry: `https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md#<version without dots>`,
such as `#21341` for 2.1.341, so each version is its own URL for deduplication.

Worked example (a breaking change touching two repos):

```
- [ ] **Windows `PreToolUse` hooks that double backslashes now do harm** - Claude Code changelog, 2026-12-09
  Since 2.1.341, Bash on Windows refuses most commands whose backslashes a `PreToolUse` hook doubled. Such a hook is unneeded since 2.1.340 and can make `rm` delete the wrong files.
  -> `Claude`: check that no hook in `templates/hooks/` rewrites Windows paths; `claude-casebook`: add this case to `write-hook`.
  https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md#21341
```

A full edition produced by a dry run: `example-2026-12-09.md`, next to this file. It shows the
format only; it is not a source for later runs.

An item touching two repos names both on its `->` line, as above. An item that only matters
"in general" has no `->` line to write: drop it.

## Footer

Last line of the body, one HTML comment holding JSON:

```
<!-- claude-watch {"cutoff": "<ISO 8601 UTC of this run>", "claude_code_version": "<newest version read>", "deprecations_sha256": "<hex or null>", "urls": ["<every primary URL listed in this issue>"], "notes_for_next_edition": ["<note>"]} -->
```

`notes_for_next_edition`: at most 5 notes, one sentence each, for the next run to act on:
- a source or query that kept nothing for several editions, or one that should be added;
- what the owner's ticks and comments show about which items they keep or ignore;
- a previous note that still holds -> carry it over, reworded if it changed.

Nothing to note -> `[]`. Example:
`["HN queries kept nothing for 3 editions: try 'claude skills' instead of 'agent skills'.", "Owner ticked only Claude-repo items twice: rank those first."]`

Normalize URLs before writing and before comparing: lowercase host, no `www.`, no query
string, no trailing slash. A value that cannot be read -> `null`, never a guess.
