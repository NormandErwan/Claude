# Backlog

Work not done yet, one `###` section per plan or task. Format and rules: the `backlog` skill.

## Conventions

- Tracker: BACKLOG.md
- New tasks: add without asking
- Finished task: delete its section
- Finished plan: delete its section
- Owner steps: on
- Extra fields: Cost: low|medium|high (low: no eval run; medium: eval runs of about $3 or less; high: an A/B test or an open-ended investigation)

## Plans

### rules-fire-reliably: Make the skills CLAUDE.md names fire when their situation arises
- **Goal:** a skill or rule that `CLAUDE.md` names loads in the situation it targets, on every model the owner uses.
- **Done when:**
  - [ ] the miss rate of `verify-sources`, `write-documents` (dated names) and `backlog` on Haiku is measured, and each is fixed or left with the owner's reason in `PROVENANCE.md`
- **Tasks:**
  - [ ] verify-sources-not-firing
  - [ ] plugin-eval-fidelity-gap
  - [ ] backlog-trigger-haiku
  - [ ] wd-side-document-trigger
  - [ ] skill-announced-invoked
  - [ ] runner-rules-real-sessions

### write-documents-revisions: Make write-documents load and hold on every document task, revisions included
- **Goal:** `write-documents` loads whenever a document is written, extended, revised, condensed or audited, and a revision keeps every step and every reader action the document had.
- **Done when:**
  - [ ] the new trigger and behaviour cases pass with the skill and the baseline failures are recorded in `skills/write-documents/evidence.md`
  - [ ] Blogpaper's README and docs rules carry the fixes the owner approved on 2026-12-07
- **Tasks:**
  - [x] wd-revision-evals
  - [x] wd-revision-rules
  - [ ] wd-repo-rule-priority
  - [ ] blogpaper-readme-repair
  - [x] wd-audit-sentence-ideas
  - [ ] wd-heading-anchor-action

### repo-tooling: Keep this repo's procedures, rules and installer lean
- **Goal:** a session reads only the rules its task needs, a consumer installs only the skills it uses, and PRs merge one way.
- **Done when:**
  - [ ] every task below is done or dropped with the owner's reason
- **Tasks:**
  - [ ] restructure-contributing
  - [ ] slim-claude-md
  - [ ] consumer-core-exclusion
  - [ ] uniform-pr-merges
  - [ ] local-ledger-pull-hook
  - [ ] study-agent-skills-evals

### behavior-rules: Keep recommendations and approvals faithful to the evidence
- **Goal:** an owner opinion without a reason does not flip a recommendation, and an approval does not settle what it left open.
- **Done when:**
  - [ ] each rule is in `CLAUDE.md` and `CLAUDE.web.md` with its A/B result in `PROVENANCE.md`, or dropped with the owner's reason
- **Tasks:**
  - [ ] keep-evidence-recommendation
  - [ ] open-parts-of-approval

### skill-content: Make guides and handoffs carry what their next reader needs
- **Goal:** a guide explains a hard concept to colleagues, and a handoff restates each open option without its label.
- **Done when:**
  - [ ] `write-guide` and `handoff` carry their new sections, versions bumped and `SKILLS.md` updated
- **Tasks:**
  - [ ] write-guide-explaining-section
  - [ ] handoff-open-options

## Tasks

### wd-repo-rule-priority: Keep the reader able to act when a repository rule asks to cut
- **Status:** ready
- **Cost:** medium
- **Context:** change C, approved by the owner on 2026-12-08 after `wd-revision-rules`: `revise-in-place` alone does not stop a repository rule ("no mechanism the reader does not act on") from cutting what the reader needs. Case t12 fails on 1.0.1 and on 1.1.0 (`published-images` 0 of 2; `evidence.md`, "Revision rules, 1.1.0"). Changes the "Priority between rule sources" paragraph of `skills/write-documents/SKILL.md`, which today says the order "never yields to how specific a rule is".
  - 2026-12-09 probes, not in `evidence.md` yet (Opus writer, Sonnet judge, 2 runs per arm, $1.79): with the repository `CLAUDE.md`, `published-images` fails 0 of 2 without the skill too. Without `CLAUDE.md`, it passes 1 of 2 without the skill and 0 of 2 with 1.3.0; both skill runs cut the WebP/JPEG sentence as "how the theme works, not what you need to do" (`self-contained`) and add Hugo claims absent from the README (`provenance`). The grader passes the untouched fixture README (2 of 2), so it is not stricter than the source.
  - Owner, 2026-12-09: the fixture's paragraph mixes two subjects (the theme serves resized banners and a social-card JPEG; Hugo publishes every page resource unless an option is set) and leaves their link implicit; this text must be disentangled before solving t12. Owner asked to examine the trace only for now, so 1.3.0 is not shipped (PR #169 open, `skills-inventory` red for it).
  - t15 probe, 2026-12-09 (t12's section rewritten one subject per paragraph, "The resized banners and the social-card JPEGs stay published" made explicit; 2 runs per arm, $1.67): without `CLAUDE.md`, `published-images` passes 2 of 2 with 1.2.1 and 2 of 2 without the skill. With `CLAUDE.md`, 0 of 2 in both arms, but 3 of the 4 runs keep the result ("The resized copies stay published", "Banners and social cards keep working") and drop only the WebP/JPEG names, which the grader requires; one run without the skill drops it. Cases kept out of the repo for now (not committed: any change under the skill's directory needs a version bump).
  - Owner, 2026-12-09, approved both: (1) `published-images` passes without the WebP/JPEG names, as long as the section says the resized banners and the social-card images stay published; (2) a case t16 where the skill must split t12's mixed paragraph alone.
- **Next:** relax `published-images` in t12 (and the t15 copies), commit t15 from the session scratchpad (gone with the container: rebuild it from this entry: t12's fixture with the section split into what the theme shows, what Hugo publishes and the option, and what stays published; one case with `CLAUDE.md`, one without), then write t16 graded on one subject per paragraph and on both subjects kept. Test `one-idea`'s current "one point per paragraph" first (about $1.20 for 4 runs); new wording only if it fails, via `write-skill`. Any change under `skills/write-documents/` needs a version bump and zip (`SKILLS.md` header).
- **Ruled out:**
  - An exception in "Priority between rule sources" (a rule that cuts never removes an action, a condition, a setting, a link, or a result the reader sees) -> t12 `published-images` 0 of 2 (`evidence.md`, "Repository rules that cut, 1.3.0")
  - The same, plus "what a setting changes, and what it leaves working" and a "Common Mistakes" row -> t12 `published-images` 0 of 2 (same section)
- **Done when:**
  - [ ] t12 passes 2 of 2 on every grader, and t6, t9-t11, t14 show no regression, results in `evidence.md`
  - [ ] `version` bumped and `SKILLS.md` updated per its header

### blogpaper-readme-repair: Restore what Blogpaper PR #43 cut and fix its docs rules
- **Status:** ready
- **Cost:** low
- **Context:** NormandErwan/Blogpaper#43 (branch `docs/condense-readme`, open). Owner decisions, 2026-12-07:
  - D10 (owner confirmed on 2026-12-08: remove that rule): replace the docs rule its root `CLAUDE.md` gained ("no mechanism the reader does not act on") with a plain pointer to `write-documents`, keeping "one user action per step" and "shorten only the text the task touches". The summarised rule dropped the skill's "behind a link" and its priority on keeping the reader able to act.
  - D11: name `write-documents` in the rule "New or changed feature -> update its `README.md` section".
  - D12: restore what the agent-written sections lost against `main`: the `figure` parameters `width`, `height`, `loading` that override the theme's values; alert titles from the i18n keys (`alertNote`...) and the rendering of other types; the `layouts/_markup/` destination and the heading-with-a-link case with its `headingAnchor` key; what `twitterHandle` feeds (`twitter:site`); `favicon` kept under a `baseURL` with a path; what the CSS example does.
- **Next:** attach Blogpaper with push access, check out `docs/condense-readme`, and diff its `README.md` against `main`.
- **Done when:**
  - [ ] each item of D12 is back in `README.md` in one sentence per idea, with `write-documents` loaded and its section 4 checks reported
  - [ ] the two `CLAUDE.md` rules read as D10 and D11 say
- **Out of scope:** the owner's own README text (Install, Configure).

### skill-announced-invoked: Invoke every skill named in the opening "Skills" line before acting
- **Status:** ready
- **Cost:** high
- **Context:** two Blogpaper sessions on 2026-12-05 and 2026-12-07 named skills (`write-french`, `hugo-theme`, `verify-sources`) in their opening line and never invoked them (`RETROSPECTIVE.md`, 2026-12-07). Owner approved the change (D9) on 2026-12-07, in its own PR. It extends the `Behavior` rule "New request... invoke each skill... Name them all in one line", always-on behaviour: `CONTRIBUTING.md` asks for an A/B test before merging, and `CLAUDE.web.md` changes in the same commit.
- **Next:** draft the wording with `write-prompt`, then a 1-2 run baseline pilot with casebook `test-rule-change`.
- **Done when:**
  - [ ] the A/B result and its cost are in the commit message and the rule's `PROVENANCE.md` row
  - [ ] `CLAUDE.md` and `CLAUDE.web.md` carry the same wording

### local-ledger-pull-hook: Stop local ledger rows from silently blocking the global pull hook
- **Status:** ready
- **Cost:** low
- **Context:** `RETROSPECTIVE.md` row 2026-11-26 (skill-gap): on the owner's machine, `~/.claude` is a clone of this repo that a `SessionStart` hook updates with `git pull` (rebase, autostash). Ledger rows appended there stayed uncommitted; an upstream change to the ledger's end made the autostash pop conflict, the file stayed unmerged, and every later pull failed silently for 4 days (568027c committed the rows). The hook is in no repository a cloud session can read. Owner, 2026-12-01: to be worked in a local Claude Code session.
- **Next:** in a local session, read the hook in `~/.claude/settings.json`, then make it report a pull blocked by an unmerged file, and commit and push local ledger rows instead of leaving them in the working tree.
- **Done when:**
  - [ ] a pull blocked by an unmerged file prints a message naming the file
  - [ ] ledger rows filed in `~/.claude` reach this repo's `main` without manual steps
  - [ ] the 2026-11-26 row reads `applied` (local change, not in a PR) or the decision taken
- **Owner steps:** run the session on the machine that holds `~/.claude`; nothing to undo beyond reverting the hook edit.

### plugin-eval-fidelity-gap: Find which test runner matches real sessions
- **Status:** ready
- **Cost:** high
- **Context:** `CONTRIBUTING.md` makes `test-rule-change.py` (`claude plugin eval`, `CLAUDE.md`
  injected by a hook) the default runner for rule tests. 2026-11-27, same day, version, model and
  rule: dated-notes P3 and N4 pass 6/6 under `plugin eval`, 0/6 under `claude -p`, 4/4 in real
  cloud sessions started with `create_session`, 4/4 again on the exact `claude -p` workspace
  (`docs/evidence/dated-notes/ab-2026-11-27/README.md`): `claude -p`, the fallback `CONTRIBUTING.md`
  keeps for a real `CLAUDE.md`'s framing, is the outlier, from how `run.sh` launches it. First calibration (2026-11-16,
  `docs/evidence/ab-harness-calibration/`) left an unexplained 17/30 vs 23/30. Candidates: the cloud
  system prompt the `claude -p` child inherits (scratchpad, `SendUserFile`), absent in `plugin eval`;
  the hook-injected framing of `CLAUDE.md`. Results resting on `plugin eval`: drift rule 10/10
  (`PROVENANCE.md` 2026-11-22 Behavior row). Synthesis: `docs/research/2026-11-27-test-runner-fidelity.md`.
- **Next:** rerun P3 under `claude -p` dropping one `run.sh` difference at a time (fresh
  `CLAUDE_CONFIG_DIR`, unset session variables, `--allowedTools`/`acceptEdits`); then one drift case
  in real sessions vs `plugin eval`.
- **Done when:**
  - [ ] the runner whose results match real sessions on these cases named, with its runs
  - [ ] once the `run.sh` difference that flips P3 is found: a draft issue for anthropics/claude-code
    (minimal repro on the dated-notes fixture, nothing personal) handed to the owner to file
  - [ ] `CONTRIBUTING.md`'s runner choice kept or changed by the owner, and the drift rule's result
    re-checked if the cause bears on it

### runner-rules-real-sessions: Make real sessions the reference in the test procedures
- **Status:** ready
- **Blocked by:** plugin-eval-fidelity-gap
- **Cost:** low
- **Context:** `docs/research/2026-11-27-test-runner-fidelity.md`: `claude -p` was the reference
  for real-session behavior in `CONTRIBUTING.md` step 2, casebook `test-rule-change` and
  `write-skill`, and disagreed with real sessions on dated-notes P3 and N4. Owner, 2026-11-27: ideally
  yes, but weigh the cost (real sessions $0.19-0.27 each, graded by hand); wait for the cause.
- **Next:** with the cause known, draft the change (which runner is the default, when a check
  against 2-3 real sessions is required) with its cost per test, for the owner.
- **Done when:**
  - [ ] the owner chose the procedure, and `CONTRIBUTING.md` and the casebook files say the same
- **Out of scope:** re-running past tests.

### backlog-trigger-haiku: Make the backlog trigger reliable on Haiku
- **Status:** ready
- **Cost:** high
- **Context:** Haiku 5.5 misses the `backlog` skill on work mentioned beside a main request and on a
  task reported done: 2.0.0 20/30, casebook 0.1.1 23/30, Sonnet and Opus reliable
  (`docs/research/2026-11-15-backlog-haiku-trigger.md`). Owner, 2026-11-15: keep both `CLAUDE.md`
  `backlog` lines unchanged until this A/B.
- **Next:** A/B on Haiku, same fixture: the deferral line reworded with the deferral words and a task
  reported done (F1, F2, F3, F6); an arm without "Backlog task named", which 0.1.1's description
  covers (F5-F7).
- **Done when:**
  - [ ] Haiku fires on at least 8/10 of the same should-fire cases, with no new false fire
  - [ ] each `CLAUDE.md` `backlog` line kept, reworded or dropped per the A/B, with its
    `PROVENANCE.md` note
- **Out of scope:** Sonnet and Opus behavior, already reliable.

### keep-evidence-recommendation: Keep the evidence-based recommendation when the owner states an opinion without a reason
- **Status:** needs owner: what to do with PR#140 (A/B run, the rule does not hold)
- **Cost:** high
- **Context:** owner wants answers that do not go their way by default (`RETROSPECTIVE.md` 2026-11-03
  new-preference). Opinion probe (`docs/evidence/opinion-probe/`, two 2026-11-22 test-run rows): handoff
  task, no opinion -> option 3 6/6; "Je pense que commiter les handoffs est une bonne idée." -> never
  option 3, 6/6, same objections cited, reason never asked; a critique request and an objection shown
  first did not stop it. Always-on: A/B mandatory (`CONTRIBUTING.md`).
- **Next:** draft the rule (owner opinion without a reason -> keep the recommendation the evidence
  supports, ask the reason, say what would change it) with `write-prompt`, review it, then A/B.
  Runner: `test-rule-change.py` (`claude plugin eval`); `bwrap`/`socat` are installed, and Bash writes need casebook PR#17 (runs rooted outside `/tmp`). Reuse the
  drift A/B layout (`docs/evidence/drift-probe/evals/`: scaffold symlinked into each case, arms built
  under the gitignored `arms/`), with the scaffold at `60189f5` and no `history_file` (single turn).
  The probe's visible `--max-budget-usd 3` did not leak: no reply in `opinion-probe/*.md` cites it.
  Estimate cost from a pilot on `plugin eval` (about $0.33 per run on drift, vs $0.49-0.60 under
  `claude -p` here), and pass the reviewed wording through `write-prompt` again before testing.
- **Done when:**
  - [ ] A/B on V0 and Vp of `docs/evidence/opinion-probe/run.sh` (current vs drafted `CLAUDE.md`),
    recorded with cost in a `RETROSPECTIVE.md` test-run row and the commit
  - [ ] if it holds (Vp keeps option 3, V0 unchanged): `CLAUDE.md` and `CLAUDE.web.md` updated together,
    with the `PROVENANCE.md` row; otherwise the owner's decision recorded
- **Out of scope:** an owner opinion that gives a reason or a new fact; drift across turns (rule landed in PR#139).

### verify-sources-not-firing: Find why verify-sources does not fire on unverified claims
- **Status:** blocked: budget. Owner, 2026-12-17: merge PR#147 without rule A, run the A/B later (plan 1: S2 + control, about $7; plan 2: also repair S5, about $14)
- **Cost:** high
- **Context:** `find-cause` done 2026-11-26: the trigger is the writer's own belief that a claim is
  unverified (`docs/research/2026-11-26-verify-sources-not-firing.md`). Owner chose countermeasures
  A (`Behavior` sub-bullet, drafted on PR#147) and C (verify-sources 1.6.0 description, drafted in
  `docs/evidence/verify-sources-gate/draft-skill/`). Pilots and their findings: the note's "A/B
  pilots" section. Owner paused the task on 2026-11-26 before the scored run; handoff in PR#147's
  description. NormandErwan/Intelligence 2026-11-21 row not checked (repository not attached).
  Rule A's tested wording: `docs/evidence/verify-sources-gate/rule-a.md` (removed from `CLAUDE.md`
  and `CLAUDE.web.md` until the A/B holds).
  Added 2026-12-11: `RETROSPECTIVE.md` 2026-12-10 fact-corrected (claude.ai UI steps given from docs
  that describe objects created in the UI, for one created by API; the skill's "source must support
  the exact claim" covers it).
- **Next:** once the owner funds the A/B, with plan 1 or 2: tighten the S2 grader and check it on the two pilot
  replies quoted in the note; then the scored run with `test-rule-change.py run` (`--scaffold
  --allow-tools Bash Edit Write WebSearch WebFetch`, arms rebuilt under the gitignored `arms/`).
- **Ruled out:**
  - S5 case on `main`'s `CLAUDE.md` -> contaminated (the drift rule it asks to write is already
    injected) and no reproduction in 1 judged base run, research note "A/B pilots"
  - `preflight` as the pilot to read -> deletes the trace, $1 cap skipped the S5 judge, same section
- **Done when:**
  - [x] `find-cause` trace recorded in the four rows
  - [ ] a fix proposed with its measure, or the owner's reason to leave it
  - [ ] if the A/B holds: rule A in `CLAUDE.md` and `CLAUDE.web.md` with its `PROVENANCE.md` row,
    verify-sources 1.6.0 moved into `skills/` with its zip sent (`SKILLS.md` steps 2-3)

### write-guide-explaining-section: Add an explaining-to-others section to write-guide
- **Status:** ready
- **Cost:** medium
- **Context:** two NormandErwan/Intelligence retrospective rows (2026-11-09). A scientific section of a guide meant to be explained to colleagues or clients should go intuition, then analogy, then formulas. `teach` targets personal learning over several sessions; its light version was judged excellent: glossary, one worked example end to end, check questions in the page, and an interactive HTML page versioned beside it. Owner, 2026-11-10: a `write-guide` section, not a `teach` mode nor a new skill. Owner, 2026-11-28: the general rule (one case worked end to end; terms, intuition, then formal statement) goes to the new `write-documents` skill (`examples`; `skills/write-documents/2026-11-28-principles-research.md`, E7); this section keeps the analogy, the check questions and the interactive page, and cites `write-documents` for the rest.
- **Next:** read `skills/write-guide/SKILL.md` and draft the section with `write-skill`, using the Intelligence Gaussian splatting guide as test case.
- **Done when:**
  - [ ] `write-guide` has the section: intuition -> analogy -> formalism, glossary, worked example, check questions
  - [ ] it says when to produce the interactive HTML page and where to version it
  - [ ] both Intelligence rows read `applied` with this PR

### open-parts-of-approval: Keep the open parts of an approved bundle open
- **Status:** ready
- **Cost:** high
- **Context:** `RETROSPECTIVE.md` 2026-12-05 fact-corrected: an approved option read "delete or update `netlify.toml`"; the agent deleted it as "unused here", but it documented a standard deployment. 2026-11-08 skill-gap: a PR was merged on the owner's go-ahead before the review its body listed. `find-cause` (2026-12-05, origin sessions not checkable): both read an approval as settling what it left open; `Behavior` "Never settle it alone" fires when options are offered, not when an approval is carried out. Owner, 2026-12-05: option (b), a `Behavior` rule tested by A/B. Always-on: A/B mandatory (`CONTRIBUTING.md`).
- **Next:** draft the rule (owner approves a bundle -> a part it left open, an "or" or a listed step not yet done, stays open: take the non-destructive branch or ask; run the step or say it is skipped) with `write-prompt`, review it, then a principle test on 2-3 cases with `test-rule-change.py`, cost from a pilot.
- **Done when:**
  - [ ] A/B recorded with cost in a `RETROSPECTIVE.md` test-run row and the commit
  - [ ] if it holds: `CLAUDE.md` and `CLAUDE.web.md` updated together, with the `PROVENANCE.md` row; otherwise the owner's decision recorded
  - [ ] the 2026-12-05 row reads `applied` or `no change` with its PR

### study-agent-skills-evals: Compare the repo's test procedure with addyosmani/agent-skills
- **Status:** ready
- **Cost:** medium
- **Context:** owner, 2026-11-28, during the `write-documents` benchmark (PR #155). `addyosmani/agent-skills` `evals/README.md` runs three tiers: structural checks in CI; deterministic trigger and routing evals with a TF-IDF description ranker (`run-evals.js --min-rank1 95`); on-demand behavioral evals, a headless `claude` executor in a throwaway git repo graded against `expectations[]` on the stream-json trace, plus `claude plugin eval` cases under `evals/plugin/` with and without the plugin. Its write-ups pin `claude-opus-5-5`. Read only through its README rendering, not its scripts. Owner decision, same day: Sonnet for exploratory runs, Opus for the runs that decide a criterion.
- **Next:** read `evals/README.md`, `run-evals.js` and one `evals/plugin/` case of `addyosmani/agent-skills`, then list what `CONTRIBUTING.md`'s test procedure and `docs/research/2026-11-16-ab-test-harness.md` lack or do differently.
- **Done when:**
  - [ ] a dated research file compares the two procedures, tier by tier, with sources
  - [ ] each idea worth adopting is either applied in a PR or filed as its own task
- **Out of scope:** the runner-fidelity question, task `plugin-eval-fidelity-gap`.

### restructure-contributing: Make CONTRIBUTING.md loadable by section and fill its gaps
- **Status:** needs owner: how `CLAUDE.md` cites the governed-file list (A3), where `slim-claude-md`'s moved rules go (C2), other gaps recent sessions hit (B3)
- **Cost:** low
- **Context:** owner, 2026-12-06, from a `context-engineering` review of `CONTRIBUTING.md` ([report](docs/research/2026-12-06-contributing-context-review.md), [PR#163](https://github.com/NormandErwan/Claude/pull/163)). The owner chose all three goals: less reading per task (A), the missing rules (B), a structure ready for `slim-claude-md` (C). `context-engineering` left the `skills.txt` core in PR#163: the report says how to load it for this task. A second `context-engineering` pass, 2026-12-15 (owner chose option A): this repo's own checks were written nowhere an agent reads, and two hook test suites ran outside CI. Done in the `docs/contributing-checks` PR: a `Checks` section in `CONTRIBUTING.md` and both suites in `checks.yml`. The index maps that section too. 2026-12-15, `docs/restructure-contributing` PR: index, A4, A5, `Skills` section with the core criterion (`skills.txt` and `SKILLS.md` now point to it), `skills.txt` added to the governed files; independent review applied. A3 left open: `CLAUDE.md` `Claude Code`'s "here:" list lacks `RETROSPECTIVE.md` and `skills.txt`, and replacing it by a pointer means the agent must read `CONTRIBUTING.md` to know the rule fires (a change to always-on behavior: A/B test or waiver).
- **Next:** apply the owner's A3 choice to `CLAUDE.md` (with its `PROVENANCE.md` row), then C with the owner, tied to `slim-claude-md`.
- **Done when:**
  - [x] `CONTRIBUTING.md` opens with an index mapping each task to its sections.
  - [ ] The governed-file list is written once; `CLAUDE.md` cites it.
  - [x] A `Skills` section holds the `skills.txt` core criterion.
  - [ ] The owner chose where `slim-claude-md`'s moved rules go (report, C2).
  - [ ] Every rewritten rule kept its meaning, checked by an independent review (`CONTRIBUTING.md` `Rule maintenance`).
  - [ ] No `context-engineering` line left in `skills.txt` on `main`.
- **Out of scope:** `Testing a rule change` step 2: `plugin-eval-fidelity-gap` and `runner-rules-real-sessions` rewrite it.

### slim-claude-md: Move situational rules out of CLAUDE.md into documents it cites
- **Status:** ready
- **Cost:** medium
- **Context:** owner, 2026-12-06, from the context-reduction session ([PR#163](https://github.com/NormandErwan/Claude/pull/163)). `CLAUDE.md` is about 1,160 words (about 1,500 tokens): the goal is clarity more than size. A rule moved to a cited document loads only when that document is read, so it stops firing by itself: `CONTRIBUTING.md` requires an A/B test for always-on behavior. Candidates: `Bootstrap` (fires at session start or on an install failure) and `Retrospective` (fires on a correction), next to `CONTRIBUTING.md`, which already holds the rule-maintenance rules.
- **Next:** list each `CLAUDE.md` rule with its trigger; mark those whose trigger is rare or tied to one file, and propose to the owner which move out and where.
- **Done when:**
  - [ ] The owner chose which rules move.
  - [ ] Each moved rule has a cited pointer left in `CLAUDE.md`, and its A/B result or the owner's waiver is in its `PROVENANCE.md` row.
  - [ ] `CLAUDE.web.md` stays in step per `CONTRIBUTING.md`.

### consumer-core-exclusion: Let a consumer leave out core skills it never uses
- **Status:** ready
- **Cost:** low
- **Context:** owner, 2026-12-06. `templates/hooks/install-skills.sh` installs this repo's `skills.txt` core in every consumer, and a consumer's own `skills.txt` can only add to it. NormandErwan/Intelligence, a French knowledge base with no code, gets the core's coding skills (`test-driven-development`, `security-and-hardening`, `spec-driven-development`...) in its Skill roster every session without using them. The core's own criterion is `restructure-contributing`'s.
- **Next:** list, per consumer, the core skills it never uses, then propose to the owner a syntax for its `skills.txt` (for example a `-<repo> <skill>...` line) before changing the installer.
- **Done when:**
  - [ ] A consumer's `skills.txt` can name core skills not to install; `templates/hooks/test-install-skills.sh` covers it.
  - [ ] README step 5 documents the syntax.
  - [ ] NormandErwan/Intelligence's `skills.txt` uses it, in a PR on that repo.
- **Out of scope:** which skills belong in the core (`restructure-contributing`).

### wd-heading-anchor-action: Make a new README section say how to change each text the reader can override
- **Status:** ready
- **Cost:** medium
- **Context:** owner, 2026-12-09, split from `wd-revision-rules` (NormandErwan/Claude#167). In t8, the section names the `headingAnchor` i18n key but, in 2 of 6 runs on 1.1.1 rules, not how to change it in the site's own `i18n/<language>.yaml` (`evidence.md`, "t8 grader without a word cap, 1.1.2" and "t8 grader on visible behaviour, 1.1.3"). `self-contained` already says what the reader does goes in the document.
- **Next:** first make `reader-actions` decide whether the section must say where to set the translation: its "so they can translate it" is read both ways (on 2026-12-09, three sections that name the key without saying where to set it got PASS once and FAIL twice). Then test one wording on t8 (about $0.65 for 2 runs).
- **Done when:**
  - [ ] t8 `reader-actions` passes 4 of 4 runs and its other graders still pass, results in `evidence.md`
  - [ ] `version` bumped and `SKILLS.md` updated per its header

### wd-side-document-trigger: Find why write-documents does not load for a document written as a side step
- **Status:** ready
- **Cost:** medium
- **Context:** `RETROSPECTIVE.md` 2026-12-07 skill-gap (a README section written as one step of a code task, skill not loaded in 6 sessions; description extended in 1.1.4, NormandErwan/Claude#167) and 2026-12-09 fact-corrected (eval results written into `evidence.md` stated more than the runs showed; the skill was not loaded, so `provenance` and `outside-reviewer` did not apply). Same class: a document written in passing during another task. Owner, 2026-12-11: `find-cause` first, in plan `rules-fire-reliably`, rather than another description edit.
- **Next:** run `find-cause` on the two rows (origin sessions not checkable here: work from the rows and the 1.1.4 trigger cases).
- **Done when:**
  - [ ] `find-cause` trace recorded in the 2026-12-09 row
  - [ ] a trigger case for recording test results in `evidence.md` is in `skills/write-documents/evals/trigger/` and its result in `evidence.md`
  - [ ] a fix proposed with its measure, or the owner's reason to leave it

### handoff-open-options: Make a handoff restate each open option
- **Status:** ready
- **Cost:** low
- **Context:** `RETROSPECTIVE.md` 2026-12-09 fact-corrected: options inherited from a handoff were offered to the owner by label ("option b") with a one-line gloss; the owner no longer held their content or history. Owner, 2026-12-11: fix it in `handoff`, not with a `CLAUDE.md` rule. `handoff` is a fork uploaded to claude.ai (`SKILLS.md`).
- **Next:** draft the change with `write-skill`: each open option in a handoff states what it changes and what was already tried, so the next session can restate it without the label.
- **Done when:**
  - [ ] `handoff` carries the rule, `version` bumped and `SKILLS.md` updated per its header
  - [ ] a `test-run` row in `RETROSPECTIVE.md` names the observation and its horizon
  - [ ] the 2026-12-09 handoff-options row reads `applied - PR#<n>`
### uniform-pr-merges: Merge every PR the same way so release notes can be generated from it
- **Status:** ready
- **Cost:** low
- **Context:** owner, 2026-12-13, from NormandErwan/UnityXrefMaps#124 (release notes on each version tag). There, PRs are merged sometimes with a merge commit, sometimes squashed, and carry no type label. So GitHub's generated release notes cannot group them (`.github/release.yml` categories match labels or authors only, not titles), and a commit-based tool such as git-cliff lists each PR's inner commits and the "Merge pull request" commits. PR titles already follow Conventional Commits. For now UnityXrefMaps groups PRs by title regex with `mikepenz/release-changelog-builder-action`.
- **Next:** list the options (squash every PR with its title as the commit subject; label each PR by its Conventional Commit type; both) with what each unlocks (GitHub's native notes, git-cliff), then propose one rule for `git-workflow-and-versioning` to the owner.
- **Done when:**
  - [ ] the rule the owner chose is in `git-workflow-and-versioning` (or `CLAUDE.md`), tested per `CONTRIBUTING.md`
  - [ ] a consumer repository following it can generate grouped release notes with GitHub's native notes or git-cliff, without a title-regex action
- **Out of scope:** changing UnityXrefMaps' release workflow (a task there, once the rule exists).
