# Bi-weekly Claude practice watch: sources and existing tools

Research of 2026-12-09. Input for a scheduled Claude Code cloud session (web search + `gh api`,
no login) that opens a GitHub issue every two weeks with up to about 10 community practices or
tools relevant to this repo, `NormandErwan/claude-casebook` and `NormandErwan/Intelligence`, plus
breaking model or product changes. LinkedIn is out of scope.

Every endpoint below was fetched on 2026-12-09 from a cloud session behind the agent proxy. A
status line `200` means the body was fetched, not that the content was read in full. Failures
are marked `[BLOCKED]`.

## Topic keywords used to judge relevance

From [README.md](https://github.com/NormandErwan/Claude/blob/main/README.md): Claude Code skills,
`SessionStart` hooks, plugin marketplace (`/plugin marketplace add`), `CLAUDE.md` rules, skill
evals and A/B tests, backlog, retrospective, cloud sessions. From the casebook: `write-skill`,
`write-hook`, `find-cause`, `prevent-drift`, `backlog`. From Intelligence: a markdown knowledge
base kept by Claude Code sessions.

## Environment caveat for the scheduled session

In this research session, several GitHub paths were closed by the proxy, so the watch must be
tested in its own environment before relying on them:

- `[BLOCKED]` https://github.com/anthropics/claude-code/releases.atom - 403 (same for
  `github.com/.../commits/main.atom` and `api.github.com/.../releases.atom`, 404/403).
  The `github.com` atom feeds are not reachable here.
- `gh api repos/anthropics/claude-code/...` (releases, commits) - 403 "GitHub access to this
  repository is not enabled for this session". `gh api search/...` and
  `raw.githubusercontent.com` work without attaching anything. The `add_repo` tool answered
  `read_available` for `anthropics/claude-code`, meaning git clone/fetch of public repos is served
  anonymously, but repo-scoped API calls need the repository attached with `access: "push"`.
- Rate limit seen for `gh api search/*`: 30 requests per window
  (`gh api rate_limit` returned `search.limit = 30`). A watch of about 15 queries fits.

Design consequence: prefer `raw.githubusercontent.com` files and `search/*` endpoints, which
worked unattached.

## 1. Sources

Signal: H = most items worth reading, M = needs filtering, L = mostly noise.

### 1.1 Anthropic official

| Source | URL | Format | Covers | Signal | Frequency | No login |
|---|---|---|---|---|---|---|
| Claude Code CHANGELOG | [raw](https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md) | Markdown, `## <version>` headings, bullets, no dates; 1.6 MB, newest first (top was `2.1.341`) | Every Claude Code release: features, settings, fixes | H for breaking changes and new features, but long (about 80 lines per version) | Several releases per week | Yes (200) |
| Docs release notes (API/Console/Agent SDK) | [page](https://platform.claude.com/docs/en/release-notes/overview) (same content at `docs.claude.com`) | HTML, dated sections ("December 9, 2026 ...") | API, Managed Agents, Admin API, retirements; page text links to the Claude Code CHANGELOG | H | Several entries per week | Yes (200) |
| Claude Apps release notes | [page](https://support.claude.com/en/articles/12138966-release-notes) | HTML | claude.ai product changes | M | Weekly | Yes (200) |
| Model deprecations | [page](https://platform.claude.com/docs/en/about-claude/model-deprecations) | HTML table: API model name, state, deprecated date, tentative retirement | Breaking changes by model (fetched table lists `claude-fable-5-2`, `claude-opus-5-5`, `claude-mythos-preview` deprecated 2026-06-09, ...) | H for the breaking-change requirement; diff the table between editions | Per model launch or retirement | Yes (200) |
| Docs index for LLMs | [platform](https://platform.claude.com/llms.txt), [Claude Code](https://code.claude.com/docs/llms.txt) | Plain-text page index (127 KB, 53 KB) | Detects new or removed doc pages by diffing the list | M | Per docs change | Yes (200) |
| Claude blog / articles feed | [rss.xml](https://claude.com/blog/rss.xml); also [articles/rss.xml](https://claude.com/resources/articles/rss.xml) | RSS 2.0, 46 items, titles and links only | Product posts, customer stories, use cases | M | `lastBuildDate` 2026-12-09, near-daily | Yes (200) |
| Anthropic news | [page](https://www.anthropic.com/news), [sitemap](https://www.anthropic.com/sitemap.xml) | HTML only. `anthropic.com/rss.xml`, `/news/rss.xml`, `/feed.xml`, `/engineering/rss.xml`: `[BLOCKED]` - 404. Sitemap has 616 URLs, 284 under `/news/`, with `lastmod`; none under `/engineering/` | Announcements, policy, model launches | M | Several per week | Yes |
| Anthropic engineering | [page](https://www.anthropic.com/engineering) | HTML (200) | Agent/skills engineering posts, such as the Agent Skills post linked from [anthropics/skills](https://raw.githubusercontent.com/anthropics/skills/main/README.md) | H for these topics, low volume | Monthly or less | Yes |
| Unofficial Anthropic feeds (GitHub Action generated) | [news](https://raw.githubusercontent.com/Olshansk/rss-feeds/main/feeds/feed_anthropic_news.xml), [engineering](https://raw.githubusercontent.com/Olshansk/rss-feeds/main/feeds/feed_anthropic_engineering.xml), [research](https://raw.githubusercontent.com/Olshansk/rss-feeds/main/feeds/feed_anthropic_research.xml), [claude changelog](https://raw.githubusercontent.com/Olshansk/rss-feeds/main/feeds/feed_claude_changelog.xml), [claude blog](https://raw.githubusercontent.com/Olshansk/rss-feeds/main/feeds/feed_claude.xml) | RSS 2.0 (200 each). `feed_claude_code.xml`: `[BLOCKED]` - 404 | Fill the missing official feeds. News newest item 2026-12-05; research 2026-12-09; claude changelog 2026-12-09; engineering last build 2026-11-25 | H (stands in for the missing official RSS) | Daily build | Yes. Dependency on a third party: [Olshansk/rss-feeds](https://github.com/Olshansk/rss-feeds), MIT, 764 stars, pushed 2026-12-09 |
| Another unofficial blog feed | [tim-hilde/anthropic-rss](https://raw.githubusercontent.com/tim-hilde/anthropic-rss/main/README.md): `https://tim-hilde.github.io/anthropic-rss/rss.xml` (not fetched) | RSS with full article text, daily 06:00 UTC | claude.com blog only | L (duplicates the official feed) | Daily | Not verified |
| Claude status | [atom](https://status.claude.com/history.atom), [rss](https://status.claude.com/history.rss) | Atom/RSS (200) | Incidents | L for this watch (outages, not practices) | Frequent | Yes |
| anthropics/claude-code | [repo](https://github.com/anthropics/claude-code) (158,674 stars, pushed 2026-12-09, no license field via search API) | GitHub search API; repo-scoped API blocked here | Releases, issues | M | Daily | Search yes; repo API see caveat |
| anthropics/skills | [README](https://raw.githubusercontent.com/anthropics/skills/main/README.md) (206,354 stars, pushed 2026-12-04) | Raw Markdown; README points to the [Agent Skills spec](https://agentskills.io) | Reference skills, spec | H when its tree changes; low volume | Weekly or less | Yes |
| Other anthropics repos | [claude-plugins-official](https://github.com/anthropics/claude-plugins-official) (49,515 stars, Apache-2.0, pushed 2026-12-09), [claude-cookbooks](https://github.com/anthropics/claude-cookbooks) (MIT), [claude-code-action](https://github.com/anthropics/claude-code-action) (MIT, pushed 2026-12-08) | GitHub | Official plugins, cookbooks, the GitHub Action | M | Daily | Search yes |
| Agent Skills spec | [agentskills/agentskills](https://github.com/agentskills/agentskills) (28,030 stars, Apache-2.0, pushed 2026-11-04) | GitHub | The open `SKILL.md` standard; relevant to this repo's skill format | H when the spec changes | Monthly | Search yes |

### 1.2 GitHub discovery

All via `gh api search/...`, which worked unattached. Quote results from the session's
`gh api rate_limit` (30 searches per window).

| Query (endpoint `search/repositories` unless noted) | Result on 2026-12-09 | Signal |
|---|---|---|
| `q=topic:claude-skills&sort=stars` | 21,109 repos; top: `thedotmack/claude-mem` 122k stars | L by stars alone: dominated by large, established repos |
| `q=topic:claude-code+created:>2026-11-25&sort=stars` | 12,799 repos created in two weeks; top 1,147 stars | M: the date window is the useful filter; need star floor (for example 50) |
| `q=topic:claude-code-skills+pushed:>2026-12-01&sort=stars` | 867 repos; top `shanraisshan/claude-code-best-practice` 69,786 stars (MIT) | M |
| `q=topic:agent-skills&sort=stars` | 56,552 repos | L unfiltered |
| `q=topic:claude-skills+created:>2026-11-25&sort=stars` | 2,598 repos; top 584 stars | M |
| `search/code?q=filename:SKILL.md+path:.claude/skills` | 573,440 files | L: volume, not curation |
| `search/code?q=filename:SKILL.md+pushed:>2026-12-01` | `gh` returned "unexpected end of JSON input" (no result) | not usable as written |
| `search/commits?q=repo:...&sort=committer-date` without text | HTTP 422: "Search text is required when searching commits" | not usable for commit feeds |

Practical filter for "up to 10 items": `created:>(today-14d)` plus a star floor, then rank by
stars and drop repos already listed in a previous issue. A `topic:` query returns thousands of
repos; stars-sorted without a date window returns the same giants every time.

Curated lists (the commit feed for each is `[BLOCKED]` as `github.com/.../commits/*.atom` - 403; read the README with `raw.githubusercontent.com` and diff it against the previous edition instead):

| List | Stars, pushed, license | Notes |
|---|---|---|
| [hesreallyhim/awesome-claude-code](https://raw.githubusercontent.com/hesreallyhim/awesome-claude-code/main/README.md) | 59,728, 2026-12-09, NOASSERTION | README 248 KB (200); hand-picked, most active |
| [VoltAgent/awesome-agent-skills](https://github.com/VoltAgent/awesome-agent-skills) | 37,954, 2026-12-07, MIT | 1000+ skills from official teams |
| [ComposioHQ/awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills) | 81,324, 2026-09-18, no license | Stale since September |
| [travisvn/awesome-claude-skills](https://raw.githubusercontent.com/travisvn/awesome-claude-skills/main/README.md) | 16,052, 2026-04-28, no license | Stale since April (README fetched, 200) |
| [VoltAgent/awesome-claude-code-subagents](https://github.com/VoltAgent/awesome-claude-code-subagents) | 27,056, 2026-11-02, MIT | Subagents, off-topic for skills |
| [shanraisshan/claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice) | 69,786, 2026-12-09, MIT | Best-practice guide, active |
| [marckrenn/claude-code-changelog](https://raw.githubusercontent.com/marckrenn/claude-code-changelog/main/README.md) | 910, 2026-12-04, no license | Tracks prompts and feature flags per Claude Code release; README fetched (200). Its README mentions a status badge and X/Sponsors, no feed URL found in a grep for rss/feed/atom |

### 1.3 Community

| Source | URL | Format | Signal | Status |
|---|---|---|---|---|
| Hacker News Algolia API | `https://hn.algolia.com/api/v1/search?query=<q>&tags=story&numericFilters=created_at_i>T,points>30` (also `search_by_date`) | JSON | H when points-filtered. Query "claude code": 35 stories over 30 points since 2026-11-08, top 999 points; "agent skills": 6; "SKILL.md": 1; "CLAUDE.md": 0 | 200, no login. Use `--data-urlencode`: an unencoded `>` broke the request in a shell |
| HN front page feed | [news.ycombinator.com/rss](https://news.ycombinator.com/rss) | RSS | L (no topic filter) | 200 |
| hnrss.org filtered feed | `https://hnrss.org/newest?q=claude+code&points=50` | RSS | n/a | `[BLOCKED]` https://hnrss.org/newest?q=claude+code&points=50 - 502 |
| Reddit r/ClaudeAI, r/ClaudeCode | `.../top.json`, `.../.rss`, `.../top/.rss?t=week`, `old.reddit.com`, `api.reddit.com` | JSON/RSS | Likely H, but unreachable | `[BLOCKED]` https://www.reddit.com/r/ClaudeAI/top.json?t=week - 403; `[BLOCKED]` https://www.reddit.com/r/ClaudeAI/.rss - 404; `[BLOCKED]` https://www.reddit.com/r/ClaudeCode/.rss - 429; `[BLOCKED]` https://api.reddit.com/r/ClaudeAI/top?t=week&limit=3 - 403; `[BLOCKED]` https://api.pullpush.io/reddit/search/submission/?subreddit=ClaudeAI&size=2 - 429. `www.reddit.com/r/ClaudeCode/` returned 200 but only 8 KB (a wall, not a listing). Reddit is not a dependable source from this proxy; use WebSearch with `site:reddit.com` instead |
| Simon Willison, everything | [atom](https://simonwillison.net/atom/everything/) | Atom (200), latest entry 2026-12-09 | M: broad AI, many posts a week | 200 |
| Simon Willison, tag feeds | [claude-code](https://simonwillison.net/tags/claude-code.atom), [skills](https://simonwillison.net/tags/skills.atom), [anthropic](https://simonwillison.net/tags/anthropic.atom) | Atom (200 each) | H: narrow tags. The skills feed includes "Donating Agent Skills to the Agentic AI Foundation" (2026-10-22). `[BLOCKED]` https://simonwillison.net/tags/claude-skills.atom - 404; `[BLOCKED]` https://simonwillison.net/tags/agent-skills.atom - 404 | 200 |
| Claude Code Daily Digest (Buttondown, jpazminob) | [rss](https://buttondown.com/jpazminob/rss), [archive](https://buttondown.com/jpazminob/archive/) | RSS (200), 30 items, newest 2026-12-09 | M: independent, unofficial aggregator; a search summary notes some issues contain internally inconsistent dates ([search result](https://buttondown.com/jpazminob/archive/claude-code-daily-digest-august-10-2026/)). Useful as a candidate generator, not as a fact source | 200 |
| TLDR AI | [rss](https://tldr.tech/api/rss/ai) | RSS (200), 7.8 KB, built 2026-12-09 | L: general AI | 200 |
| Latent Space | [feed](https://www.latent.space/feed) | RSS (200), 2026-12-09 | M: agent engineering | 200 |
| Pragmatic Engineer | [feed](https://newsletter.pragmaticengineer.com/feed) | RSS (200), 2026-12-09 | M: some AI-coding posts, mostly paid-gated | 200 |
| Interconnects | [feed](https://www.interconnects.ai/feed) | RSS (200), 2026-12-07 | L for practices | 200 |
| Import AI | [feed](https://importai.substack.com/feed) | RSS (200), 2026-12-07 | L | 200 |
| Hamel Husain, Eugene Yan, swyx, Zvi, Martin Fowler, Ethan Mollick | [hamel](https://hamel.dev/index.xml), [eugeneyan](https://eugeneyan.com/rss/), [swyx](https://www.swyx.io/rss.xml), [zvi](https://thezvi.substack.com/feed), [fowler](https://martinfowler.com/feed.atom), [mollick](https://www.oneusefulthing.org/feed) | RSS/Atom, all 200 | M: evals and agent practice posts (Hamel, Eugene), occasional | 200 |
| AI News (smol.ai) | [news.smol.ai/rss.xml](https://news.smol.ai/rss.xml); [buttondown ainews](https://buttondown.com/ainews/rss) | RSS (200 both) | Stale: smol.ai newest item in the fetched feed is 2026-09-09; buttondown feed last built 2025-04-25 | dead for this watch |
| `[BLOCKED]` | https://www.anthropic.com/rss.xml - 404; https://www.nlp.elvissaravia.com/feed - connection failed (000); https://claude.ai/blog - 403; https://rss.beehiiv.com/feeds/claude.xml - 404 | | | |

## 2. Existing tools

Search done with `gh api search/repositories` (2026-12-09) and two web searches.

### 2.1 Feed-to-issue automation (the delivery half)

| Tool | URL | Status | License | Fit |
|---|---|---|---|---|
| guilhem/rss-issues-action | [repo](https://github.com/guilhem/rss-issues-action) | 21 stars, pushed 2026-10-02 | Apache-2.0 | Creates one issue per RSS/Atom item, skips existing issue titles including closed ones, `lastTime` window, labels. One issue per item is not a curated digest of 10; useful for the one stream that must be exhaustive (model deprecations, Claude Code releases). README states it builds a Dockerfile from the referenced ref, so pin a commit SHA ([README](https://raw.githubusercontent.com/guilhem/rss-issues-action/HEAD/README.md) was fetched through `HEAD`; the `main` path returned 404) |
| SecOpsNews/template-feed-to-issues | [repo](https://github.com/SecOpsNews/template-feed-to-issues) | 1 star, pushed 2026-11-22 | MIT | Template, one issue per new item. Tiny project. Not adoptable as a dependency |
| kronprinzmagma/ki-news-aggregator | [repo](https://github.com/kronprinzmagma/ki-news-aggregator) | 2 stars, pushed 2026-12-09 | MIT | "Daily AI briefing ... ingests 15 sources, scores with Claude Haiku" per its description. Closest in shape (score, then digest), but general AI news for product people, tiny, one author. A design reference, not a dependency |
| maxisurfer/ai-news-digest | [repo](https://github.com/maxisurfer/ai-news-digest) | 0 stars, pushed 2026-11-14 | GPL-3.0 | Email/Discord digest on GitHub Actions. Copyleft and unmaintained in practice. Skip |

### 2.2 Claude Code skills and plugins for news or docs

| Tool | URL | Status | License | Fit |
|---|---|---|---|---|
| odysseus0/feed (`rss-digest` skill) | [repo](https://github.com/odysseus0/feed) | 18 stars, pushed 2026-09-01 | none | "RSS CLI for AI agents. Bring your own algorithm." A [search result](https://claudemarketplaces.com/skills/odysseus0/feed/rss-digest) describes a skill that pulls recent entries, triages and summarizes them; the directory page itself now returns `[BLOCKED]` https://claudemarketplaces.com/skills/odysseus0/feed/rss-digest - 410. No license means no safe reuse. Pattern only |
| costiash/claude-code-docs | [repo](https://github.com/costiash/claude-code-docs) | 59 stars, pushed 2026-12-09, NOASSERTION | NOASSERTION | Keeps official docs available inside Claude Code. Answers "what does the doc say", not "what is new". Not a watch |
| marckrenn/claude-code-changelog | [repo](https://github.com/marckrenn/claude-code-changelog) | 910 stars, pushed 2026-12-04 | none | Diffs prompts and feature flags per release; the only source here that sees undocumented changes. Input, not replacement |
| Official CHANGELOG + docs release notes | see 1.1 | active | n/a | The primary data for breaking changes; no wrapper needed |

### 2.3 Existing digests (single high-signal inputs)

- Claude Code Daily Digest: [Buttondown RSS](https://buttondown.com/jpazminob/rss), daily, independent and unofficial; also listed on [Product Hunt](https://producthunt.com/products/the-claude-code-daily) (via [search](https://www.producthunt.com/products/the-claude-code-daily/alternatives)). No license or repo seen. Usable as one candidate feed, with the date caveat above.
- A search for an official Anthropic or "Claude Code weekly" newsletter found none ([search](https://www.producthunt.com/products/the-claude-code-daily/alternatives) listed only the community daily digests and a Monday "This week in Claude" mention of unknown publisher).
- Unofficial feeds for official pages: Olshansk and tim-hilde (section 1.1).

No tool found does the whole job (Anthropic official + GitHub discovery + community, deduplicated across editions, filtered by this owner's topics). The filtering is judgment against the topic list above, which is what a Claude session does well.

## 3. Recommendation

**Compose, with a thin build.** Poll existing machine-readable sources, let the scheduled session
do the scoring and write one issue. Do not adopt a feed-to-issue Action for the digest (one issue
per item, no judgment). Optionally add `guilhem/rss-issues-action` later only for a separate
"breaking changes" stream.

Why not adopt: none of the tools in section 2 combines GitHub discovery, Anthropic official and
community, and none filters by this owner's topics. Why not pure build: the unofficial feeds
(Olshansk, Buttondown digest) already cover the missing official RSS at no cost.

### Shortlist ranked by expected signal for these topics

1. [Claude Code CHANGELOG.md](https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md): diff versus the last version seen (store the version in the issue).
2. [Docs release notes](https://platform.claude.com/docs/en/release-notes/overview) and [model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations): the breaking-change section; diff the table.
3. [Simon Willison tag feeds](https://simonwillison.net/tags/claude-code.atom) (claude-code, skills, anthropic): highest community signal per item.
4. GitHub `search/repositories` with `created:>(today-14d)`, `topic:claude-code` / `claude-skills` / `agent-skills`, star floor, sorted by stars.
5. HN Algolia: `claude code` and `agent skills`, `points>30`, last 14 days.
6. [Olshansk feeds](https://raw.githubusercontent.com/Olshansk/rss-feeds/main/feeds/feed_anthropic_engineering.xml) (engineering, news, claude changelog) for Anthropic items without an official RSS; plus [claude.com/blog/rss.xml](https://claude.com/blog/rss.xml).
7. [awesome-claude-code README](https://raw.githubusercontent.com/hesreallyhim/awesome-claude-code/main/README.md) diffed against the previous edition's saved list of entries.
8. [Claude Code Daily Digest RSS](https://buttondown.com/jpazminob/rss) and [Latent Space](https://www.latent.space/feed) as candidate generators; verify claims against a primary source.
9. [anthropics/skills](https://raw.githubusercontent.com/anthropics/skills/main/README.md), [agentskills spec](https://github.com/agentskills/agentskills), [marckrenn changelog](https://github.com/marckrenn/claude-code-changelog): check only for changes.

Drop: Reddit (403/404/429 from this proxy; use `WebSearch` with `site:` instead, and mark it
best-effort), status feeds, smol.ai, hnrss.org, TLDR AI, Interconnects, Import AI.

### Avoiding repeats across editions

- Label every watch issue (for example `claude-watch`) and, at the start of a run, read the last
  two or three with `gh api 'repos/NormandErwan/Claude/issues?labels=claude-watch&state=all&per_page=3'`
  (cloud sessions refuse `gh issue` porcelain; only `gh api` REST works).
  This needs the target repo attached to the session (see the caveat above).
- End each issue body with a machine-readable footer: the last Claude Code version seen, the
  deprecation-table hash, the HN `created_at_i` cutoff, and the canonical URLs of every item
  listed. The next run reads the footer, skips listed URLs, and sets its windows from it.
- Normalize URLs (drop query strings, trailing slashes, `www.`) before comparing.
- Use a windowed query (`created:>`) from the previous issue's date, not a fixed 14 days, so a
  missed run does not lose items.
- Re-list an item only with a stated delta (new release, new version, breaking change), matching
  the repo rule "state only the delta" in `CLAUDE.md`.
- Test the first run in the scheduled session's environment: this research session could not
  read repo-scoped GitHub API endpoints or `github.com` atom feeds, and the target repo for the
  issue was not attached.
