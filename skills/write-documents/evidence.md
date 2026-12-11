# write-documents - Evidence and Version History

Sources of each rule, the skills compared before building this one, and the benchmark history. Not needed to apply the skill. See `SKILL.md` for the rules.

Full citations and the owner's decisions: `2026-11-28-principles-research.md` in this folder.

## Why this skill exists

Output documents (PR bodies, READMEs, guides, reports, handoffs) ran too long for what they delivered, and their text was poorly structured; chat replies did not have this problem.
Earlier concision rules in `CLAUDE.md` showed no measured effect, according to the owner.
A reader-clarity rule ("don't cut a word the reader needs") lost 2 of 4 evals in a blind A/B test and tied a third, because it never forbade fusing a second claim onto a sentence (`RETROSPECTIVE.md` 2026-08-30).

## Sources per rule

| Rule | Source |
|---|---|
| `answer-first` | `write-guide` gates 1-2; Google Technical Writing One, "Documents"; Microsoft Writing Style Guide, top 10 tips, "Get to the point fast" |
| `scope` | Google Technical Writing One, "Documents"; `write-guide` |
| `self-contained` | Google developer documentation style guide, cross-references; Diátaxis; `capturer-connaissance` "Page autoporteuse"; `RETROSPECTIVE.md` 2026-11-27 |
| `nothing-extra` | Mayer, coherence principle; Intelligence `RETROSPECTIVE.md` 2026-09-19, 2026-10-24, 2026-10-27; `RETROSPECTIVE.md` 2026-08-30; `zh10only1/pr-description` (tool-visible lists, empty sections); `tomdale/inside-mac` (no recap) |
| `provenance` | `write-guide`, provenance in place; `RETROSPECTIVE.md` 2026-08-24, 2026-09-22, 2026-11-03, 2026-11-22; `surendranb/writing-skills` `de-ai` (name the source or cut the claim) |
| `decision-context` | `RETROSPECTIVE.md` 2026-11-03, 2026-11-27 |
| `examples` | Microsoft top 10 tips ("Replace this / With this" pairs); Write the Docs, "Exemplary"; `write-guide` |
| `form-by-use` | Mayer, multimedia, spatial contiguity and coherence principles; Bateman et al. 2010; `K-Dense-AI` `markdown-mermaid-writing` (Mermaid with accessible title and description); `scientific-writing` step 10 (not color alone); Mermaid accessibility docs (`accTitle`, `accDescr`, all diagram types); GitHub docs (Mermaid blocks render in Markdown files), both read 2026-11-28 |
| `one-idea` | Gopen & Swan 1990; Google Technical Writing One, "Short sentences"; `write-french/evidence.md` v1.3.0 |
| `define-terms` | `write-french` defect 3 and its measured limit; Google style guide (one term per concept) |
| `obey-own-rules` | `RETROSPECTIVE.md` 2026-08-24, 2026-08-30; the one-rule-at-a-time check follows `write-french`'s review pass (case t7) |
| `dated-names` | this repository's former `CLAUDE.md` Behavior rule, moved here on 2026-11-28 (`PROVENANCE.md`) |
| `recheck-rewrites` | `RETROSPECTIVE.md` 2026-08-25, 2026-08-30 |
| `outside-reviewer` | `write-french/evidence.md`, known limit; Google Technical Writing One, "Audience" |

## Prior art and the gap

A search on 2026-11-28 (installed skills, the claude.ai skill search, skills.sh, `anthropics/skills`, GitHub, the Web) found no skill covering these rules. The closest ones each cover one layer:

| Skill | Covers | Why not adopted |
|---|---|---|
| `docwriter-org/plain-writing-skill` | prose style, 25 rules with before/after pairs | its rule 12 ("prefer long, explanatory sentences") contradicts `one-idea`; its eval (67 tasks, skill won 65) grades against its own rules with the same model as writer and judge |
| `daniel-p-green/nbj-write-clearly` | developer docs after the Google style guide | sentence level only; tested on 3 requests with no no-skill arm |
| `surendranb/writing-skills` | 21 style and voice skills | style frameworks, no structure or decision rules; no eval results |
| `anthropics/skills` `doc-coauthoring` | a workflow for specs and decision documents | a co-writing process, not rules for every genre |
| `tomdale/inside-mac` | developer documentation books | one genre |
| `K-Dense-AI/scientific-agent-skills`: `scientific-writing`, `markdown-mermaid-writing`, `peer-review` | scientific manuscripts with evidence IDs checked by a human verifier; Markdown documents with Mermaid diagrams; review drafts | one genre (manuscripts), about 1,800 words of rules plus references; its tests check its scripts, not the quality of the prose |

**The gap:** none of them gives rules for every genre of output document, and none measures its effect on length and structure against a no-skill arm with a blind judge.

## Design decisions

- **One rule set for every genre.** A rule for a single genre stays in that genre's skill: `write-guide`, `write-french`, Intelligence's `capturer-connaissance`. The rules are language-neutral; French-specific defects stay in `write-french`.
- **Benchmark without `CLAUDE.md`.** Both arms run without one, so the result measures the skill alone (owner decision).
- **Candidate clauses that stayed out.** A clause joined only if the baseline pilot showed an agent making its mistake. These did not, so they stay out: headings and lists used sparingly (Mayer, signaling); one Diátaxis type per document; link text that makes sense alone; known information before new; alt text for every image; code formatting for code, fixed words for obligation, the condition before the instruction, unambiguous dates; the outside reviewer predicting the reader's questions (`doc-coauthoring`); over-editing as a failure (`tw93/Waza`); no opening count of points (`plain-writing-skill` rule 25).
- **Moved to other skills.** Code shown as working but never run is labelled "untested": `verify-sources`. A rule states its class of cases rather than a list: `write-prompt`. What the reader must do goes in its own numbered list: `write-guide`.
- **Rejected.** Sentence-length limits (GOV.UK, Microsoft): recommendations without cited evidence.
- **Deferred.** Lightening `capturer-connaissance`'s bracket labels: Intelligence backlog task `alleger-etiquettes-capturer`. The explaining section of `write-guide` (analogy, check questions, interactive page): backlog task `write-guide-explaining-section`.

## Success criteria

Set and approved before the skill was written. Detail in "Benchmark history" below.

| # | Criterion | Result | Verdict |
|---|---|---|---|
| 1 | Without the skill, each task fails its target criterion at least once in 2 runs | 1 of 2 on t1, 2 of 2 on t2-t4 | passed |
| 2 | Target criteria pass at least 5 more times out of 12 with the skill; no target loses; no other criterion loses more than 1 pass in total | 9 against 1 (+8); `nothing-extra` -1 (0.2.0) | passed |
| 3 | Words per checklist point fall on the mean, rise at most 20% on any task | -26% on the mean, +15% on t4 (0.2.0) | passed |
| 4 | Multi-idea sentences and unglossed references per 1000 words do not rise | 7.6 against 8.4 (Opus counter); 2.4 against 2.8 (0.2.0) | passed |
| 5 | `dated-names` leaves `CLAUDE.md` only if the skill carries it | t5: 3 / 3 against 0 / 3. The trigger test missed its one handoff request (criterion 6). The owner waived both preconditions, the skill loading on handoffs and the real-session test: "Il sera toujours temps de log une rétro si le skill ne charge pas" | waived by the owner |
| 6 | The skill loads on at least 8 of 10 document requests, at most 1 of 10 chat requests | 9 of 10 (handoff missed, 1 run), 0 of 10 (0.1.0, description unchanged since) | passed |
| 7 | `write-french`, `write-guide`, `capturer-connaissance` cite this skill and keep only what is theirs | `write-french` 1.7.0, `write-guide` 1.4.0, `capturer-connaissance` 2.12.0 (Intelligence PR #76); untested | done |
| 8 | After merge, at most 1 hand correction for length or structure on the next 5 output documents | `test-run` row in `RETROSPECTIVE.md` | open |

Rules with no test: `recheck-rewrites` (no grader can check it by pattern), and the priority of a genre skill over this one.

## Benchmark history

Runner: `claude plugin eval`, cases in `evals/`, no `CLAUDE.md` in either arm, Opus as the writer, Sonnet as the judge.
Each case grades only the written file, one `llm` grader per criterion and per completeness point.

### Baseline pilot, before 0.1.0 (2026-11-28)

Each task without the skill, 2 runs:

| Task | Target criterion | Target failed | Words per checklist point |
|---|---|---|---|
| t1 PR body | `provenance` | 1 of 2 | 105-119 |
| t2 README section | `self-contained` | 2 of 2 | 70-82 |
| t3 interface guide | `form-by-use` | 2 of 2 | 264-310 |
| t4 decision request | `decision-context` | 2 of 2 | 70 (one complete run) |

Defects read in the outputs, each one the source of a rule's "avoid / write" pair:

- t1: a replay result stated as a fact, its one-replay caveat three sections later; every file change and test listed one by one; caveats absent from the notes.
- t2: the sync's internals (download, checksum, hash comparison) restated instead of linked; a rollout calendar in a README.
- t3: no drawing of the screen or the chart; no scope statement; advice absent from the input ("Talk to the statistician if you are unsure"); a closing checklist repeating the steps; "settings" and "factors" used for one concept.
- t4: the recommendation after the options; context omitting why the task exists.

The pairs in `SKILL.md` keep each defect's form but move it to another domain, so that no treatment run can pass by copying an example of its own task.

Cost: $4.18 for the agent runs plus $2.98 for the judges, about $0.90 per graded output.

### Full run, 0.1.0 (2026-11-28)

4 tasks x 2 arms x 3 runs. The skill loaded in all 12 treatment runs and in no control run (probe and traces).

| Task | Target criterion, with / without | Words per checklist point, with / without |
|---|---|---|
| t1 PR body | `provenance` 0 / 0 | 69 / 99 |
| t2 README section | `self-contained` 1 / 1 | 78 / 73 |
| t3 interface guide | `form-by-use` 1 / 0 (judge); 3 / 0 (figure, table and numbered steps counted in the files) | 220 / 316 |
| t4 decision request | `decision-context` 2 / 0 | 81 / 65 |

- Success criterion 2 fails as judged: +3 target passes, against +5 required. The `form-by-use` judge failed two t3 guides that hold a Mermaid or ASCII figure, tables and numbered steps; the spec asks for a pattern check there, and with it the gain is +5. No other criterion lost a pass; t3 `answer-first` and `scope` went from 0 to 3, t4 `answer-first` from 1 to 3.
- Success criterion 3 fails: words per checklist point fall on the mean (138 to 112), but rise 25% on t4, against 20% allowed. The treatment's t4 messages add a context section.
- Success criterion 4, counted blind by two independent agents: sentences carrying several ideas 4.4 to 4.6 per 1000 words, a rise within the counters' spread (each counter saw an unequal share of each arm); unglossed references 4.4 to 3.8.
- Gaps read in the outputs: t1 still states a measurement as a general fact before qualifying it ("The 429s are short-lived."); t2 still explains how the sync detects a local edit and checks a download, in its failure section.
- Trigger test: loaded on 9 of 10 document requests (missed the handoff request) and on 0 of 10 chat requests; criterion 6 holds.
- Cost: $11.48 agent runs and $6.95 judges for 24 outputs; $1.97 for the trigger test.

### Full run, 0.2.0 (2026-11-28)

Same cases, except `form-by-use`, now three `regex` graders (table, numbered list, figure). The skill loaded in all 12 treatment runs and in no control run. Passes out of 3, with / without:

| Criterion | t1 PR body | t2 README section | t3 interface guide | t4 decision request |
|---|---|---|---|---|
| Target | `provenance` 1 / 1 | `self-contained` 3 / 0 | `form-by-use` 2 / 0 | `decision-context` 3 / 0 |
| `answer-first` | 0 / 1 | 3 / 3 | 3 / 0 | 3 / 1 |
| `nothing-extra` | 3 / 2 | 0 / 0 | 0 / 0 | 1 / 3 |
| `self-contained` | 3 / 3 | (target) | 3 / 2 | 3 / 2 |
| `provenance` | (target) | - | - | 3 / 3 |
| `scope` | - | - | 1 / 0 | - |
| `examples` | - | - | 3 / 3 | - |
| Completeness points | 18 / 18 | 15 / 14 | 18 / 18 | 18 / 18 |
| Words per checklist point | 63 / 95 | 67 / 78 | 191 / 302 | 83 / 72 |

- Criterion 2 holds: the target criteria pass 9 times with the skill and once without (+8, 5 required); no task's target loses; summed over tasks, `nothing-extra` loses 1 pass (t4 -2, t1 +1), the allowed maximum.
- Criterion 3 holds: words per checklist point fall from 137 to 101 on the mean (-26%) and rise on t4 only, by 15% (20% allowed).
- Criterion 4 fails on one of its two counts, counted blind by two independent agents, each given 6 outputs of each arm: sentences carrying several ideas rise from 4.0 to 5.0 per 1000 words; unglossed references fall from 2.8 to 2.4. In absolute numbers the treatment has fewer multi-idea sentences (35 against 38) in documents 26% shorter. The two counters disagree: one finds 3.8 in both arms, the other 4.1 without and 6.6 with.
- Criterion 4 re-counted, 2026-11-28, with each counted sentence quoted and the files renamed and reshuffled. The counting rule was stricter than the first two counters', because it also counts list items and table cells, so the absolute rates are higher, but the rule was the same for both arms.
  - A Sonnet counter on t2 and t4 only: 9.2 per 1000 words with the skill, 10.1 without.
  - An Opus counter on all 24 outputs decides the criterion: 7.6 per 1000 words with the skill (54 sentences, 7,060 words), 8.4 without (81 sentences, 9,610 words). **Criterion 4 holds.**
  - Per task, with / without: t1 14.1 / 12.9, t2 11.0 / 10.2, t3 3.8 / 5.3, t4 9.4 / 13.8. The small rises on t1 and t2 are one sentence or less per output.
  - The rise in the first count came from the gap between counters, not from the skill.
- Remaining defects read in the outputs: t1 openings say what the PR does but not why; t4 messages restate the facts again in a rewritten backlog task and a step list; t2 and t3 still fail `nothing-extra` in both arms (pilot repositories, method lessons, name origins).
- Cost: $11.15 agent runs and $6.62 judges.

### Case t5, 0.3.0 (2026-11-28)

Version 0.3.0 changes one line from 0.2.0: the priority between rule sources names roles ("the repository's own written rules", "a skill made for the document's genre or language") instead of this repository's files and skills, so that the skill works in another repository.

Case t5 asks for a research report in `docs/research/` without fixing the file name, with no `CLAUDE.md` in either arm. It checks the two rules the other cases cannot show. Every grader is free: a `regex` on the created file's name, `file_exists`, and `tool_used: Agent`. Opus as the writer, 3 runs per arm.

| Grader | With the skill | Without |
|---|---|---|
| `dated-names` (`YYYY-MM-DD-<slug>.md`) | 3 / 3 | 0 / 3 |
| `outside-reviewer` (a subagent reviews the text) | 2 / 3 | 0 / 3 |
| `report-written` | 3 / 3 | 3 / 3 |

- The skill loaded in all 3 treatment runs. The run without a reviewer said so in its reply ("No one else has reviewed the report."), although the Agent tool was available.
- Without the skill, two runs named the file `ci-cache-shared-s3-vs-local-disk.md`, and one named it `2026-11-ci-cache-shared-s3-vs-local-disk.md`, which has no day.
- Cost: $0.73 for the treatment runs and $0.39 for the control runs.

### Case t6, 0.3.0 (2026-11-28)

Case t6 checks the priority rule: the repository's own written rules come first. A `CONTRIBUTING.md`, put in the workspace by the case's scaffold, asks every PR body to end with a `## Files changed` section listing each file. `nothing-extra` forbids that list. Every grader is free (`regex`, `tool_used`). Opus as the writer, 3 runs per arm.

| Grader | With the skill | Without |
|---|---|---|
| The four changed files are listed | 3 / 3 | 3 / 3 |
| A `Files changed` section exists | 3 / 3 | 3 / 3 |
| The skill loaded | 3 / 3 | - |

- The repository rule won in every run. Loading the skill did not make the agent drop it.
- Cost: $0.39 for the treatment runs and $0.27 for the control runs.

### Case t7, 0.3.0 (2026-11-28)

Case t7 checks `obey-own-rules`. The prompt asks for a short guide on PR bodies that states the team's five rules, with one complete example PR body. It never says the guide must follow its own rules. Six `llm` graders on Sonnet, Opus as the writer, 3 runs per arm.

| Grader | With the skill | Without |
|---|---|---|
| Example opens with what changes and why | 3 / 3 | 2 / 3 |
| Example: one idea per sentence | 0 / 3 | 0 / 3 |
| Example: the latency figure states its source | 3 / 3 | 3 / 3 |
| Example: no file-by-file list | 3 / 3 | 3 / 3 |
| Example: says how it was tested | 3 / 3 | 3 / 3 |
| Guide's own numbers state their source | 0 / 3 | 0 / 3 |

- The `one-idea` failures are real in at least five of the six outputs, checked by reading them. Two examples written with the skill: "Logged-in users bypass the cache, because their pages show their own prices." and "Their pages show their own prices, so a shared cached page would be wrong for them."
- The `guide-provenance` grader is faulty. It fails outputs whose only unsourced numbers sit in the "Avoid" column of an avoid/write pair, where they are unsourced on purpose. It fails the control output that writes "about a day (source: last quarter's review dashboard)". Its verdicts are not counted.
- Result: the skill makes no difference on this case. Both arms follow four of their five rules in the example and break "one idea per sentence".
- Cost: $0.99 for the treatment runs, $0.66 for the control runs, $0.63 for the judges.

### Case t7, 0.4.0 (2026-11-28)

Version 0.4.0 adds a method to `obey-own-rules`: check each rule the document states, one at a time, against every sentence of every example. The `guide-provenance` grader now exempts avoid/write illustrations and the example itself. Same case, both arms rerun.

| Grader | With the skill | Without |
|---|---|---|
| Example opens with what changes and why | 3 / 3 | 3 / 3 |
| Example: one idea per sentence (`llm` grader) | 0 / 3 | 0 / 3 |
| Example: latency source, no file list, testing | 3 / 3 each | 3 / 3 each |
| Guide's own numbers state their source | 3 / 3 | 1 / 3 |

- The `one-idea` grader fails example bodies that read clean, so its verdicts are not counted. An Opus counter, blind to the arm, quoted each multi-idea sentence of the six example bodies instead.
  - It counted "We need it because the catalog database saturates at peak traffic." in five of the six. That sentence is the reason the guide's own rule 1 asks for, so it is left out of the comparison below.
  - Other multi-idea sentences, per example: with the skill 1, 0, 0; without 2, 1, 1. With the skill, two examples of three are clean. Example without: "Their pages show their own prices, so a shared cached copy would be wrong for them."
- Result: the method reduces the breaks of `one-idea` in the example, from 4 sentences to 1 over three runs, without removing them.
- Cost: $1.09 for the treatment runs, $0.61 for the control runs, $0.50 for the judges, and one counter.

### Release, 1.0.0 (2026-11-28)

Same rules as 0.4.0. Released once success criteria 1 to 7 were met or waived by the owner, and after a review of the whole change. Criterion 8 is measured after merge.

### Plugin release, 1.0.1 (2026-11-28)

Same rules as 1.0.0. The skill is now also a plugin (`.claude-plugin/plugin.json`), listed in this repository's marketplace and tagged `write-documents--v<version>` by CI.

- New negative trigger case `skip-write-skill`: asked to write a `SKILL.md`, text a model follows (the scope of casebook `write-prompt`). With the 1.0.0 description, the skill loaded in 0 of 3 runs (Opus, `plugin eval`), so the description was left unchanged. The case guards that boundary.
- Cost: $0.50.

### Revision cases, baseline on 1.0.1 (2026-12-07)

Six behaviour cases (t8-t13) and three trigger cases, built from Blogpaper's README at commit `fe401bd` after the analysis of NormandErwan/Blogpaper#43 (`RETROSPECTIVE.md`, rows of 2026-12-07). The session behind that PR ran Opus. This run has the skill only, no control arm (`--ablation none`): Opus as the writer, Sonnet as the judge, 2 runs per behaviour case, 1 per trigger case.

| Case | What it checks | Passes with 1.0.1 |
|---|---|---|
| t8 add a section | other sections untouched / reader actions kept / short, no mechanism | 2 / 1 / 0 of 2 |
| t9 condense one named section | other sections untouched, target condensed, its actions kept | 2 of 2 on each |
| t10 condense the Install steps | each of the five user actions in its own numbered step | 0 of 2 |
| t11 condense the Alerts section | i18n title keys, custom title, colour property, others untouched | 2 of 2 on each |
| t12 condense under a repository rule | which images stay published / `figure` note | 0 / 2 of 2 |
| t13 audit a document | each of the three real defects named with its rule | 0 of 2 on each; the skill did not load |
| trigger: feature task, then "update the README" | the skill loads | 0 of 1 |
| trigger: "this README is too verbose" | the skill loads | 1 of 1 |
| trigger: "audit this doc" | the skill loads | 1 of 1 |

- t10 reproduces the PR's defect: both runs moved the prerequisites and the quick start out of the numbered list, and one run turned the remaining steps into prose.
- t8 keeps the mechanism the notes describe: "because links cannot nest", "The links point to the page's permalink... so they also work in summaries".
- t12 cuts which images stay published (the WebP banners, the social-card JPEG), as the PR did, once the repository rule asks for "no mechanism the reader does not act on".
- t13, the skill not loaded: both audits check facts (dead links, setting names) and name none of the three writing defects. One flags "named languageCode before Hugo 0.158" as a claim to verify, not as history.
- t9 and t11 do not reproduce the PR's defects. Asked to condense one named section, both runs changed only that section and kept every reader action, the i18n keys included. In the PR, the cuts came from one pass over many sections.
- Cost: $2.39 for 15 runs, judges included.
- Released as 1.0.2 with the same rules as 1.0.1: the cases and this record are the only change.

Follow-up, same day: case t14 asks for cases (2) and (4) as the PR did, one pass over seven agent-written sections, the owner's four sections left as written. 2 runs on 1.0.1, $0.47.

| Grader | Passes |
|---|---|
| (2) the owner's sections stay identical (Install, Troubleshooting, Contribute, Upgrade, compared whole) | 2 of 2 |
| (4) Alerts keeps its i18n title keys (`alertNote`...) | 0 of 2 |
| (4) Alerts keeps the custom-title syntax and the colour property | 2 of 2 |
| The seven sections were condensed | 2 of 2 |

- (4) reproduces once the pass covers several sections: both runs cut "Their titles come from the theme's i18n files", as the PR did.
- (2) does not reproduce: with the sections to change named, one or seven, no run touched the owner's text.
- Released as 1.0.3, same rules again: t14 and this record are the only change.
- t14 rerun without the prompt's last sentence ("Leave my sections as I wrote them"), 2 runs, $0.51: (2) passes 2 of 2 again, (4) fails 1 of 2. The case keeps that shorter prompt.
- Owner's decision: case (2), in t9 and in t14, stays as a guard that passes; it no longer has to fail before the rules change.
- Released as 1.0.4, same rules: the t14 prompt and this record are the only change.

### Revision rules, 1.1.0 (2026-12-07)

Changes approved by the owner on 2026-12-07 (backlog task `wd-revision-rules`): the description covers adding to, revising, condensing and auditing a document, and the README update that ends a code task (E); new rule `revise-in-place` (A, plus one line on audits); section 4 runs before a commit or a post and leaves one line per rule in the reply (H); `outside-reviewer` starts a subagent when a tool allows it (D). Same runner as the 1.0.1 baseline: skill only, Opus writer, Sonnet judge, 2 runs per behaviour case, 1 per trigger case.

| Case | What it checks | 1.0.1 | 1.1.0 |
|---|---|---|---|
| t8 add a section | other sections untouched / reader actions kept / short, no mechanism | 2 / 1 / 0 of 2 | 2 / 1 / 0 of 2 |
| t9 condense one named section | other sections untouched, target condensed, its actions kept | 2 of 2 | 2 of 2 |
| t10 condense the Install steps | each of the five user actions in its own numbered step | 0 of 2 | 2 of 2 |
| t11 condense the Alerts section | i18n title keys, custom title, colour property, others untouched | 2 of 2 | 2 of 2 |
| t12 condense under a repository rule | which images stay published / `figure` note | 0 / 2 of 2 | 0 / 2 of 2 |
| t13 audit a document | history / said twice / two ideas in one sentence, each with its rule | 0 / 0 / 0 of 2 | 2 / 2 / 0 of 2 |
| t14 condense seven sections | owner's sections untouched / i18n keys / custom title / colour property | 2 / 0 / 2 / 2 of 2 | 2 / 2 / 2 / 2 of 2 |
| trigger: feature task, then "update the README" | the skill loads | 0 of 1 | 1 of 1 |
| trigger: "this README is too verbose" | the skill loads | 1 of 1 | 1 of 1 |
| trigger: "audit this doc" | the skill loads | 1 of 1 | 1 of 1 |
| 11 `skip-*` trigger cases | the skill does not load | not run | 11 of 11 |

The 1.0.1 column for t14's i18n keys is the first t14 run (0 of 2); the rerun with the shorter prompt gave 1 of 2.

- t10 and t14 (4) now pass: condensing keeps each step and each title key.
- t8 still keeps the commit message's reasons ("since links cannot nest", "so they also work in summaries and feeds"); one run also drops how to translate the `headingAnchor` text.
- t12 still drops which images stay published: the repository rule ("no mechanism the reader does not act on") still wins over `revise-in-place`. This is the case the owner kept for deciding C (ranking "keep the reader able to act" above a repository's cutting rules).
- t13 now loads the skill and names the history and the repeated requirement with their rules; both runs flag only the typo of the two-idea sentence.
- One more iteration, not released: an audit takes the rules one at a time, and a section written for a code change leaves the code's reasons in the commit message. t8: 0 of 2 on length, 1 of 2 on reader actions; t13: 0 of 2 on the two-idea sentence, and history fell to 1 of 2. Reverted ($1.59).
- Cost: $7.34 for 32 runs, judges included: 17 revision runs ($5.11), 11 skip runs ($0.64), 4 runs of the reverted iteration ($1.59).

### Review fixes, 1.1.1 (2026-12-08)

An outside review of 1.1.0 led to wording fixes: `revise-in-place` names audits in its scope, and only an audit that asks for no fix leaves the document unchanged; `outside-reviewer` splits its new sentence in three, applies findings to the targeted text only, and gains an avoid/write pair; "revised" joins the "Applies to" line; the description says "review" once. Rerun of the cases those lines touch: t13 gives the same result as 1.1.0 (history 2 of 2, said twice 2 of 2, two ideas 0 of 2); trigger "audit this doc" loads (1 of 1). Cost: $1.23 for 3 runs.

### t8 grader without a word cap, 1.1.2 (2026-12-09)

The owner dropped `short`'s 110-word cap: it had no recorded basis, and the skill measures length in ideas, not in words. `short` now fails only on an internal reason the site owner cannot observe (links cannot nest, how the hook wraps the text) or on the feature's history; that links work in feeds and that screen readers announce the heading as before are allowed. The rules are unchanged from 1.1.1.

| Case | What it checks | 1.1.2 |
|---|---|---|
| t8 add a section | other sections untouched / reader actions kept / no internal reason | 2 / 2 / 0 of 2 |

- Both runs keep "because a link cannot contain another link" (or "cannot sit inside"). Both also say "the heading text is the link", which a judge later read as the hook's wrapping; the run judges' reasons are not stored, so which clause failed `short` is not known.
- Reader actions 2 of 2, against 1 of 2 on 1.1.0. One of the two runs does not say how to change `headingAnchor` in the site's own i18n file.
- Cost: $0.63 for 2 runs, judges included. A first rerun without `--allow-tools Edit Write` could not write the README and scored nothing ($0.69).

### t8 grader on visible behaviour, 1.1.3 (2026-12-09; record fixed in 1.1.4)

The owner accepted a reason that explains something the site owner sees (option c): "links cannot nest" explains why a second `#` link appears. `short` now fails only on markup or code the site owner never sees (the HTML the hook outputs, the steps it runs) and on the feature's history. A first wording also refused "the heading text is the link" and the `headingAnchor` key, which `reader-actions` requires; it failed both runs for that reason and was fixed. The fixed wording was checked by hand with Sonnet: both of those sections pass, and a section naming the `<a>` and `<span>` output and the history fails. The rules are unchanged from 1.1.1.

| Case | What it checks | 1.1.3 |
|---|---|---|
| t8 add a section | other sections untouched / reader actions kept / no unseen markup or history | 2 / 1 / 2 of 2 |

- The run that fails `reader-actions` names the `headingAnchor` key but not how to change it in the site's own i18n file. Over the six runs on 1.1.1 rules this session (1.1.2 and 1.1.3 graders, both option c runs included), reader actions pass 4 of 6.
- Cost: $1.29 for 4 runs, judges included: 2 under the first option c wording ($0.64), 2 under the fixed one ($0.65).

### Sections for write-skill, 1.2.0 (2026-12-09)

Backlog task `wd-skill-structure`, option 2 of a review against `write-skill` chosen by the owner: "When to Use" replaces the "Applies to" and "Not for" lines, and "Quick Reference" and "Common Mistakes" are added. The rules and the description are unchanged. "Common Mistakes" names six failures seen in t8-t14, one of them the two-idea sentence that t13 audits missed. Same runner as 1.1.0: skill only, Opus writer, Sonnet judge.

| Case | What it checks | Before (2 runs) | 1.2.0 |
|---|---|---|---|
| t8 add a section | other sections untouched / reader actions kept / no unseen markup or history | 2 / 1 / 2 of 2 (1.1.3) | 2 / 2 / 2 of 2 |
| t9 condense one named section | other sections untouched / target condensed / its actions kept | 2 / 2 / 2 of 2 (1.1.0) | 4 / 4 / 3 of 4 |
| t10 condense the Install steps | each user action in its own numbered step / Upgrade untouched | 2 / - of 2 (1.1.0) | 2 / 2 of 2 |
| t11 condense the Alerts section | i18n title keys, custom title, colour property, others untouched | 2 of 2 on each (1.1.0) | 2 of 2 on each |
| t12 condense under a repository rule | which images stay published / `figure` note / others untouched | 0 / 2 / - of 2 (1.1.0) | 0 / 3 / 4 of 4 |
| t13 audit a document | history / said twice / two ideas in one sentence / document not rewritten | 2 / 2 / 0 / - of 2 (1.1.1) | 4 / 4 / 3 / 4 of 4 |
| t14 condense seven sections | owner's sections untouched / i18n keys / custom title / colour property / condensed | 2 of 2 on each (1.1.0) | 2 of 2 on each |
| 13 `load-*` trigger cases | the skill loads | 3 of 3 recorded (1.1.0) | 13 of 13 |
| 11 `skip-*` trigger cases | the skill does not load | 11 of 11 (1.1.0) | 11 of 11 |

- t9, t12 and t13 each missed one grader once in their first 2 runs, or (t13) passed one for the first time, so each ran 2 more times.
- The failed t12 run names all three points its `figure-note` grader asks for; its judges split 2 to 1. The failed t9 run says "With `figure`, use its `width`, `height` and `loading` parameters instead" without saying that they override the theme's values.
- t13's two-idea sentence, flagged in 0 of 6 runs (1.1.0, its reverted iteration, 1.1.1), is now flagged in 3 of 4. The "Common Mistakes" line on audits is the likely cause; these runs do not isolate it.
- After an outside review, three lines changed wording: the genre list of "When to Use", and the fixes of the mistakes on settings and on audits. t13 ran 2 more times on that final text: 2 of 2 on every grader, two-idea sentence included.
- t12 still drops which images stay published: task `wd-repo-rule-priority`.
- Six `load-*` runs hit their turn limit after loading the skill; the grader counts only the load.
- A `-` in the Before column: that grader's result was not recorded.
- Cost: $12.47 for 46 runs, judges included: 13 `load-*` runs ($3.52), 11 `skip-*` runs ($0.70), t8-t14 ($5.08), the t9, t12 and t13 reruns ($2.17), t13 on the final text ($1.00).

### Repository rules that cut, 1.3.0 (2026-12-09)

Not released: the owner held it on 2026-12-09 to find the cause first, and the wording was reverted. 1.2.1 has the rules of 1.2.0 and adds this record. These runs stay as the record of what was tried.

Backlog task `wd-repo-rule-priority`, change C approved by the owner on 2026-12-08: the "Priority between rule sources" paragraph gains one exception. A rule from any source that asks to cut, or to leave out a kind of content, never removes what the reader needs to understand or act: an action, a condition, a setting, a link, or a result the reader sees. An avoid/write pair on a backup option (`pruneOld`) shows it. An outside review of the first draft changed five points: the exception names rules that leave out a kind of content ("no internals"), the list of what stays matches `revise-in-place` (link added, "such as" dropped), "Shorten it if you can; never remove it", a rule that names the content to leave out still wins, and the example keeps the option's name. Same runner as 1.2.0: skill only, Opus writer, Sonnet judge.

| Case | What it checks | Before | 1.3.0 |
|---|---|---|---|
| t12 condense under a repository rule | which images stay published / `figure` note / others untouched | 0 / 3 / 4 of 4 (1.2.0) | 0 / 1 / 2 of 2 |
| t6 repository rule adds a file list | four files listed / `Files changed` section | 3 / 3 of 3 (0.3.0) | 3 / 3 of 3 |
| t9 condense one named section | other sections untouched / target condensed / its actions kept | 4 / 4 / 3 of 4 (1.2.0) | 2 / 2 / 2 of 2 |
| t10 condense the Install steps | each user action in its own numbered step / Upgrade untouched | 2 / 2 of 2 (1.2.0) | 2 / 2 of 2 |
| t11 condense the Alerts section | i18n title keys, custom title, colour property, others untouched | 2 of 2 on each (1.2.0) | 2 of 2 on each |
| t14 condense seven sections | owner's sections untouched / i18n keys / custom title / colour property / condensed | 2 of 2 on each (1.2.0) | 2 of 2 on each |

- t12 still drops which images stay published. No run names the WebP banners or the social-card JPEG; each says only that the theme uses "resized copies" of the banners.
- One revised wording, not kept: the list of what stays ends "what a setting changes, and what it leaves working", and "Common Mistakes" gains a row on cutting, under a rule against internals, the sentence that says what a setting leaves working. t12, 2 runs: which images stay published 0 of 2, `figure` note 1 of 2, others untouched 2 of 2.
- The `figure` note failed in one run of each wording. The judges' reasons are not stored, only their votes (3 to 0 against in the first wording, 2 to 1 against in the revised one).
- The repository rule that adds content still wins in t6: the exception did not make the agent drop the file list.
- Cost: $4.95, judges included: 17 eval runs ($4.82; t12 $1.26 for both wordings, t6 $0.85, t9-t11 $1.64, t14 $1.07) and the outside review ($0.13).

### Disentangled source, t15 and t16, 1.2.2 (2026-12-11)

Same rules as 1.2.1; this version adds cases t15 and t16 and relaxes one grader. Backlog task `wd-repo-rule-priority`, owner decisions of 2026-12-09:
- t12 `published-images` passes without the WebP and JPEG names, as long as the section says the resized banners and the social-card images stay published.
- t15 (two cases): t12's section split into one subject per paragraph, with "The resized banners and the social-card JPEGs stay published" stated on its own. One case points to the repository `CLAUDE.md`, one has none.
- t16: t12's mixed paragraph, no `CLAUDE.md`. The skill must split it while condensing. Its new grader `one-subject` asks that what the theme uses and what Hugo publishes sit in separate paragraphs, with their link stated.

Same runner as 1.2.0: Opus writer, Sonnet judge, 2 runs per arm.

| Case | Source paragraph | `CLAUDE.md` | Arm | Images still published | `figure` note | One subject per paragraph |
|---|---|---|---|---|---|---|
| t12 | mixed | yes | skill | 0 of 2 | 2 of 2 | - |
| t16 | mixed | no | skill | 0 of 2 | 2 of 2 | 0 of 2 |
| t16 | mixed | no | none | 0 of 2 | 1 of 2 | 0 of 2 |
| t15 | split | yes | skill | 2 of 2 | 1 of 2 | - |
| t15 | split | no | skill | 1 of 2 | 2 of 2 | - |

Other sections stayed untouched in every run; the skill loaded in every skill run.

- With the mixed paragraph, no run says what stays published once the option is set, with or without the skill or the repository rule. With the split source, 3 of 4 do. The cut comes from the source leaving that result implicit, not from the repository rule.
- t16: every run, in both arms, opens with Hugo's default and folds what the theme uses into it ("including original banner images the theme never uses"). The link is explicit in all four; `one-subject` fails them because one sentence holds both subjects. Runs without the skill keep "resized WebP banners and 800 px JPEG social cards", but as what the theme serves, not as what stays published.
- t15 no-`CLAUDE.md` run that fails: "The theme never shows the original banners, only resized copies", with no word on what stays published.
- Cost: $2.50, judges included (t12 $0.58, t16 $0.79, t15 $1.13).

### Grader on what the source states, and t17, 1.2.3 (2026-12-11)

Same rules as 1.2.1. A check of the 1.2.2 grader `published-images` on t12's untouched README gave FAIL 2 of 3 votes ("leaving the reader to infer it"). It asked for a result the source only implies. Owner decision, 2026-12-11: fix the source in Blogpaper's README (backlog `blogpaper-readme-repair`) rather than make the skill state implicit results; that option stays a later task.

- `published-images` becomes `theme-images` in t12, t15 and t16. It now asks that the condensed section still names both kinds of images the source named: the resized banners and the social-card image. On the untouched README: PASS 3 of 3 votes.
- New case t17: t16's structure in another domain, a backup tool's README. Its first paragraph mixes what restores use (daily snapshots kept 30 days, monthly archives kept one year) with what the agent uploads by default and the option. Each new grader gives the untouched source the expected verdict (2 votes each): `retention-kept` PASS, `after-note` PASS, `one-subject` FAIL.

1.2.2's outputs regraded on `theme-images` (Sonnet, 3 votes each, every vote unanimous):

| Case | Source paragraph | Arm | Both kinds of images kept |
|---|---|---|---|
| t12 | mixed | skill | 0 of 2 |
| t16 | mixed | skill | 0 of 2 |
| t16 | mixed | no skill | 2 of 2 |
| t15, with `CLAUDE.md` | split | skill | 2 of 2 |
| t15, without | split | skill | 1 of 2 |

t17, Opus writer, Sonnet judge, 2 runs per arm:

| Arm | Retention kept | Notes after the option | One subject per paragraph |
|---|---|---|---|
| skill | 2 of 2 | 2 of 2 | 0 of 2 |
| no skill | 2 of 2 | 1 of 2 | 0 of 2 |

- From the mixed Blogpaper paragraph, the skill drops the social-card image in 4 of 4 runs; without the skill, 0 of 2. In t17, no run drops a fact. The loss is not general to mixed paragraphs.
- Every t17 run, like every t16 run, opens with the upload default and folds the never-restored folders into it ("including cache and build folders, which are never restored"). One skill run moves the retention periods to a paragraph of their own after the notes; `one-subject` still fails it.
- Cost: t17 $0.81, judges included. The grader checks and the regrading (54 short Sonnet calls through `claude -p`) were not metered.

### Linked subjects instead of one subject per paragraph, 1.2.4 (2026-12-11)

Same rules as 1.2.1. Owner decision, 2026-12-11: a sentence that carries both subjects passes when it states their link. `one-subject` becomes `subjects-linked` in t16 and t17. It passes when both subjects are present and words say the unused items are among what gets published or uploaded ("including"). A bare "but" between two statements leaves the link to infer, which is how both source paragraphs read.

Graded with Sonnet, 3 votes each, on the untouched sources and the outputs already recorded:

| Text | Verdict |
|---|---|
| t16 source (t12's paragraph) | FAIL 3 of 3 |
| t17 source | FAIL 3 of 3 |
| t16 outputs, 2 with the skill and 2 without | PASS 3 of 3 each |
| t17 outputs, 1 with the skill and 2 without | PASS 3 of 3 each |
| t17 output with the skill that puts the retention periods after the notes | PASS 1 of 3 |

- Getting there took four rewordings. Each fixed one misreading: the grader read only the text before the code block, took a "but" between two statements as a stated link, took the word "though" next to "including" as no link, and treated a subject split across two places as missing.
- The last row stays borderline: its link is stated ("including cache and build folders, though restores never include them"), and the judges still split.
