# Claude practice watch - instructions for the scheduled session

A scheduled cloud session runs these steps once a week (Monday morning, Paris time) and opens
one GitHub issue for the owner. Research behind the source list:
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

1. **Repositories.** `NormandErwan/Claude` missing from the working directory -> attach it with
   `add_repo` (access `push`) and clone it. Also clone `NormandErwan/claude-casebook` and
   `NormandErwan/Intelligence` (attach with `add_repo` first): every `->` line must be checked
   against the files it names. Use `gh api` only: `gh issue` and `gh pr` are refused in cloud
   sessions.
2. **Previous editions.** `gh api 'repos/NormandErwan/Claude/issues?labels=claude-watch&state=all&per_page=3'`.
   - Read the footer of the newest one (see "Footer"). Cutoff = its `cutoff`; none -> now minus
     7 days.
   - An issue titled for this run's week already exists -> stop: this run is a duplicate.
   - Skip every URL listed in the last 3 footers, unless the item has a stated delta (new
     version, breaking change).
3. **Owner input on the previous open edition** (live run only; in a dry run, list what would
   happen):
   - Each checked box `- [x]` -> one backlog task in the repo the item names, written with the
     `backlog` skill, on a branch `chore/watch-backlog-<YYYY-MM-DD>`, one pull request per repo.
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
   "Sources indisponibles" line with its status.
5. **Select** at most 10 practice items. Keep an item only if you can name the repo it touches
   and the concrete change it suggests there. Open each kept item's primary page before writing
   its summary: never summarize from a feed title.
6. **Breaking changes.** List only changes that can break or obsolete something in the repos
   above: a model retired or changing behavior, a hook or skill format change, a setting
   removed. None -> write the line `Aucune rupture cette semaine.`
7. **Write** the issue (schema below), in French. Live run -> create the label `claude-watch` if
   missing, then `gh api repos/NormandErwan/Claude/issues -f title=... -f body=... -f 'labels[]=claude-watch'`.

## Issue schema

Title: `Veille Claude - semaine du <YYYY-MM-DD>`, the Monday of the run's ISO week.

Body, in this order:

1. One line: period covered (`du <cutoff> au <now>`, dates only), then `<N> pratiques, <M> ruptures`.
2. `## Pratiques` - one checkbox entry per item, best first.
3. `## Ruptures` - entries in the same format, or `Aucune rupture cette semaine.`
4. `## Comment s'en servir` - two lines: tick what to keep, it becomes a backlog task at the
   next run; paste in a comment any link (LinkedIn included) to analyse next week.
5. `Sources indisponibles : ...` - only if a source failed.
6. The footer.

Entry format - each field required:

```
- [ ] **<short French title>** - <source name>, <YYYY-MM-DD>
  <What it is, 1-2 sentences.>
  -> `<repo short name>` : <the concrete change it suggests there, 1 sentence>
  <primary URL>
```

Primary URL of a changelog entry: `https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md#<version without dots>`,
such as `#21341` for 2.1.341, so each version is its own URL for deduplication.

Worked example (a breaking change touching two repos):

```
- [ ] **Hooks `PreToolUse` sous Windows : doubler les antislashs devient nuisible** - Journal des versions de Claude Code, 2026-12-09
  Depuis la 2.1.341, Bash sous Windows refuse la plupart des commandes dont un hook `PreToolUse` a doublé les antislashs. Ce hook est inutile depuis la 2.1.340 et peut faire supprimer les mauvais fichiers par `rm`.
  -> `Claude` : vérifier que les hooks de `templates/hooks/` ne réécrivent pas les chemins Windows ; `claude-casebook` : ajouter ce cas à `write-hook`.
  https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md#21341
```

A full edition produced by a dry run: `example-2026-12-09.md`, next to this file. It shows the
format only; it is not a source for later runs.

An item touching two repos names both on its `->` line, as above. An item that only matters
"in general" has no `->` line to write: drop it.

## Footer

Last line of the body, one HTML comment holding JSON:

```
<!-- claude-watch {"cutoff": "<ISO 8601 UTC of this run>", "claude_code_version": "<newest version read>", "deprecations_sha256": "<hex or null>", "urls": ["<every primary URL listed in this issue>"]} -->
```

Normalize URLs before writing and before comparing: lowercase host, no `www.`, no query
string, no trailing slash. A value that cannot be read -> `null`, never a guess.
