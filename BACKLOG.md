# Backlog

Work not done yet, one `###` section per plan or task. Format and rules: the `backlog` skill.

## Conventions

- Tracker: BACKLOG.md
- New tasks: add without asking
- Finished task: delete its section
- Finished plan: delete its section
- Owner steps: on
- Extra fields: none

## Plans

### rules-fire-reliably: Make the skills CLAUDE.md names fire when their situation arises
- **Goal:** a skill or rule that `CLAUDE.md` names loads in the situation it targets, on every model the owner uses.
- **Done when:**
  - [ ] the miss rate of `verify-sources`, `write-documents` (dated names) and `backlog` on Haiku is measured, and each is fixed or left with the owner's reason in `PROVENANCE.md`
- **Tasks:**
  - [ ] verify-sources-not-firing
  - [ ] plugin-eval-fidelity-gap
  - [ ] backlog-trigger-haiku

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
  - [ ] wd-state-implicit-result
  - [ ] skill-announced-invoked
  - [x] wd-audit-sentence-ideas
  - [ ] wd-heading-anchor-action

## Tasks

### wd-repo-rule-priority: Keep the reader able to act when a repository rule asks to cut
- **Status:** ready
- **Context:** change C, approved by the owner on 2026-12-08 after `wd-revision-rules`: `revise-in-place` alone does not stop a repository rule ("no mechanism the reader does not act on") from cutting what the reader needs. Case t12 fails on 1.0.1 and on 1.1.0 (`published-images` 0 of 2; `evidence.md`, "Revision rules, 1.1.0"). Changes the "Priority between rule sources" paragraph of `skills/write-documents/SKILL.md`, which today says the order "never yields to how specific a rule is".
  - 2026-12-09 probes, not in `evidence.md` yet (Opus writer, Sonnet judge, 2 runs per arm, $1.79): with the repository `CLAUDE.md`, `published-images` fails 0 of 2 without the skill too. Without `CLAUDE.md`, it passes 1 of 2 without the skill and 0 of 2 with 1.3.0; both skill runs cut the WebP/JPEG sentence as "how the theme works, not what you need to do" (`self-contained`) and add Hugo claims absent from the README (`provenance`). The grader passes the untouched fixture README (2 of 2), so it is not stricter than the source.
  - Owner, 2026-12-09: the fixture's paragraph mixes two subjects (the theme serves resized banners and a social-card JPEG; Hugo publishes every page resource unless an option is set) and leaves their link implicit; this text must be disentangled before solving t12. Owner asked to examine the trace only for now, so 1.3.0 was not shipped (PR #169 shipped 1.2.1 instead).
  - t15 probe, 2026-12-09 (t12's section rewritten one subject per paragraph, "The resized banners and the social-card JPEGs stay published" made explicit; 2 runs per arm, $1.67): without `CLAUDE.md`, `published-images` passes 2 of 2 with 1.2.1 and 2 of 2 without the skill. With `CLAUDE.md`, 0 of 2 in both arms, but 3 of the 4 runs keep the result ("The resized copies stay published", "Banners and social cards keep working") and drop only the WebP/JPEG names, which the grader requires; one run without the skill drops it. Rebuilt and committed in 1.2.2.
  - Owner, 2026-12-09, approved both: (1) `published-images` passes without the WebP/JPEG names, as long as the section says the resized banners and the social-card images stay published; (2) a case t16 where the skill must split t12's mixed paragraph alone.
  - 2026-12-11, 1.2.2 (`evidence.md`, "Disentangled source, t15 and t16"): grader relaxed, t15 and t16 committed. Images still published: t12 0 of 2, t16 0 of 4 (both arms), t15 3 of 4. The cut follows the source leaving the result implicit, not the repository rule. t16 `one-subject` 0 of 4: every run folds what the theme uses into Hugo's default in one sentence, link explicit.
  - Owner, 2026-12-11: option B. The source is fixed in Blogpaper's README (`blogpaper-readme-repair`); the skill is not taught to state results a source only implies (deferred: `wd-state-implicit-result`). The 1.2.2 grader failed the untouched README, so 1.2.3 replaces it with `theme-images` (the section still names the resized banners and the social-card image). Regraded: the skill drops the social-card image in t12 and t16, 4 of 4 runs; without the skill, 0 of 2. New case t17 (backup tool, same structure): no fact dropped in either arm; `one-subject` 0 of 4, the same folding as t16 (`evidence.md`, "Grader on what the source states, and t17, 1.2.3").
  - Owner, 2026-12-11: a sentence carrying both subjects passes when it states their link; `one-subject` became `subjects-linked` in 1.2.4 (`evidence.md`, "Linked subjects instead of one subject per paragraph, 1.2.4").
- **Next:** read the t12 and t16 skill traces for why the social-card sentence goes, against `revise-in-place` ("a sentence that carries one gets shorter; it is not cut"), then one `write-skill` wording tested on t16's skill arm (about $0.80). Any change under `skills/write-documents/` needs a version bump and zip (`SKILLS.md` header).
- **Ruled out:**
  - `one-idea` as worded in 1.2.2 ("one point per paragraph") to split t12's mixed paragraph -> t16 `one-subject` 0 of 2, images still published 0 of 2 (`evidence.md`, "Disentangled source, t15 and t16")
  - An exception in "Priority between rule sources" (a rule that cuts never removes an action, a condition, a setting, a link, or a result the reader sees) -> t12 `published-images` 0 of 2 (`evidence.md`, "Repository rules that cut, 1.3.0")
  - The same, plus "what a setting changes, and what it leaves working" and a "Common Mistakes" row -> t12 `published-images` 0 of 2 (same section)
- **Done when:**
  - [ ] t12 passes 2 of 2 on every grader (`theme-images` included), and t6, t9-t11, t14 show no regression, results in `evidence.md`
  - [ ] `version` bumped and `SKILLS.md` updated per its header

### blogpaper-readme-repair: Restore what Blogpaper PR #43 cut and fix its docs rules
- **Status:** ready
- **Context:** NormandErwan/Blogpaper#43 (branch `docs/condense-readme`, open). Owner decisions, 2026-12-07:
  - D10 (owner confirmed on 2026-12-08: remove that rule): replace the docs rule its root `CLAUDE.md` gained ("no mechanism the reader does not act on") with a plain pointer to `write-documents`, keeping "one user action per step" and "shorten only the text the task touches". The summarised rule dropped the skill's "behind a link" and its priority on keeping the reader able to act.
  - D11: name `write-documents` in the rule "New or changed feature -> update its `README.md` section".
  - D12: restore what the agent-written sections lost against `main`: the `figure` parameters `width`, `height`, `loading` that override the theme's values; alert titles from the i18n keys (`alertNote`...) and the rendering of other types; the `layouts/_markup/` destination and the heading-with-a-link case with its `headingAnchor` key; what `twitterHandle` feeds (`twitter:site`); `favicon` kept under a `baseURL` with a path; what the CSS example does.
  - Owner, 2026-12-11 (option B of `wd-repo-rule-priority`): split the "Publish only the images in use" paragraph one subject per paragraph and state that the resized banners and the social-card JPEG stay published, as in case t15's fixture (`skills/write-documents/evals/t15-split-section-no-rule/fixture.sh`).
- **Next:** attach Blogpaper with push access, check out `docs/condense-readme`, and diff its `README.md` against `main`.
- **Done when:**
  - [ ] each item of D12 is back in `README.md` in one sentence per idea, with `write-documents` loaded and its section 4 checks reported
  - [ ] the two `CLAUDE.md` rules read as D10 and D11 say
  - [ ] the "Publish only the images in use" section has one subject per paragraph and says what stays published
- **Out of scope:** the owner's own README text (Install, Configure).

### wd-state-implicit-result: Make a condensed section state what a setting leaves working
- **Status:** ready
- **Context:** option A of `wd-repo-rule-priority`, deferred by the owner on 2026-12-11 in favour of fixing the source. A source can leave a setting's effect implicit (t12: which images stay published once `publishResources: false` is set). No run states it from that source, with or without the skill. Stating it means adding a claim the source does not make, against `provenance`. Two close wordings already failed (`evidence.md`, "Repository rules that cut, 1.3.0").
- **Next:** with the owner, decide whether the skill should state an implied result at all, then write one case where the source implies it and grade the result's presence (t12's 1.2.2 `published-images` grader in git history is a starting point).
- **Done when:**
  - [ ] the case passes 2 of 2 with the skill, the baseline result is recorded in `evidence.md`, and t6, t9-t12, t14 show no regression
  - [ ] `version` bumped and `SKILLS.md` updated per its header

### skill-announced-invoked: Invoke every skill named in the opening "Skills" line before acting
- **Status:** ready
- **Context:** two Blogpaper sessions on 2026-12-05 and 2026-12-07 named skills (`write-french`, `hugo-theme`, `verify-sources`) in their opening line and never invoked them (`RETROSPECTIVE.md`, 2026-12-07). Owner approved the change (D9) on 2026-12-07, in its own PR. It extends the `Behavior` rule "New request... invoke each skill... Name them all in one line", always-on behaviour: `CONTRIBUTING.md` asks for an A/B test before merging, and `CLAUDE.web.md` changes in the same commit.
- **Next:** draft the wording with `write-prompt`, then a 1-2 run baseline pilot with casebook `test-rule-change`.
- **Done when:**
  - [ ] the A/B result and its cost are in the commit message and the rule's `PROVENANCE.md` row
  - [ ] `CLAUDE.md` and `CLAUDE.web.md` carry the same wording

### local-ledger-pull-hook: Stop local ledger rows from silently blocking the global pull hook
- **Status:** ready
- **Context:** `RETROSPECTIVE.md` row 2026-11-26 (skill-gap): on the owner's machine, `~/.claude` is a clone of this repo that a `SessionStart` hook updates with `git pull` (rebase, autostash). Ledger rows appended there stayed uncommitted; an upstream change to the ledger's end made the autostash pop conflict, the file stayed unmerged, and every later pull failed silently for 4 days (568027c committed the rows). The hook is in no repository a cloud session can read. Owner, 2026-12-01: to be worked in a local Claude Code session.
- **Next:** in a local session, read the hook in `~/.claude/settings.json`, then make it report a pull blocked by an unmerged file, and commit and push local ledger rows instead of leaving them in the working tree.
- **Done when:**
  - [ ] a pull blocked by an unmerged file prints a message naming the file
  - [ ] ledger rows filed in `~/.claude` reach this repo's `main` without manual steps
  - [ ] the 2026-11-26 row reads `applied` (local change, not in a PR) or the decision taken
- **Owner steps:** run the session on the machine that holds `~/.claude`; nothing to undo beyond reverting the hook edit.

### plugin-eval-fidelity-gap: Find which test runner matches real sessions
- **Status:** ready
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
- **Status:** ready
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
- **Status:** ready
- **Context:** four unchecked claims though `Behavior` names `verify-sources` (`RETROSPECTIVE.md`
  2026-10-28, 2026-11-03 and 2026-11-16 fact-corrected, four rows; the 2026-11-16 one fell under the
  skill's own Red Flag "how two files differ, from an earlier read", and the file was never read). Owner: the skill was likely never loaded.
  Same class as the 2026-11-03 skill-gap row (situation-triggered skills do not fire).
  Added 2026-11-24: `RETROSPECTIVE.md` 2026-11-22 fact-corrected (a past reply judged off-scope from
  an excerpt) and skill-gap (a handoff premise on a tool checked against `--help` only), and
  NormandErwan/Intelligence `RETROSPECTIVE.md` 2026-11-21 fact-corrected (an absence in a
  third party's summary stated as a gap of the method).
- **Next:** run `find-cause` on the four rows and the 2026-11-03 skill-gap row.
- **Done when:**
  - [ ] `find-cause` trace recorded in the four rows
  - [ ] a fix proposed with its measure, or the owner's reason to leave it

### write-guide-explaining-section: Add an explaining-to-others section to write-guide
- **Status:** ready
- **Context:** two NormandErwan/Intelligence retrospective rows (2026-11-09). A scientific section of a guide meant to be explained to colleagues or clients should go intuition, then analogy, then formulas. `teach` targets personal learning over several sessions; its light version was judged excellent: glossary, one worked example end to end, check questions in the page, and an interactive HTML page versioned beside it. Owner, 2026-11-10: a `write-guide` section, not a `teach` mode nor a new skill. Owner, 2026-11-28: the general rule (one case worked end to end; terms, intuition, then formal statement) goes to the new `write-documents` skill (`examples`; `skills/write-documents/2026-11-28-principles-research.md`, E7); this section keeps the analogy, the check questions and the interactive page, and cites `write-documents` for the rest.
- **Next:** read `skills/write-guide/SKILL.md` and draft the section with `write-skill`, using the Intelligence Gaussian splatting guide as test case.
- **Done when:**
  - [ ] `write-guide` has the section: intuition -> analogy -> formalism, glossary, worked example, check questions
  - [ ] it says when to produce the interactive HTML page and where to version it
  - [ ] both Intelligence rows read `applied` with this PR

### open-parts-of-approval: Keep the open parts of an approved bundle open
- **Status:** ready
- **Context:** `RETROSPECTIVE.md` 2026-12-05 fact-corrected: an approved option read "delete or update `netlify.toml`"; the agent deleted it as "unused here", but it documented a standard deployment. 2026-11-08 skill-gap: a PR was merged on the owner's go-ahead before the review its body listed. `find-cause` (2026-12-05, origin sessions not checkable): both read an approval as settling what it left open; `Behavior` "Never settle it alone" fires when options are offered, not when an approval is carried out. Owner, 2026-12-05: option (b), a `Behavior` rule tested by A/B. Always-on: A/B mandatory (`CONTRIBUTING.md`).
- **Next:** draft the rule (owner approves a bundle -> a part it left open, an "or" or a listed step not yet done, stays open: take the non-destructive branch or ask; run the step or say it is skipped) with `write-prompt`, review it, then a principle test on 2-3 cases with `test-rule-change.py`, cost from a pilot.
- **Done when:**
  - [ ] A/B recorded with cost in a `RETROSPECTIVE.md` test-run row and the commit
  - [ ] if it holds: `CLAUDE.md` and `CLAUDE.web.md` updated together, with the `PROVENANCE.md` row; otherwise the owner's decision recorded
  - [ ] the 2026-12-05 row reads `applied` or `no change` with its PR

### study-agent-skills-evals: Compare the repo's test procedure with addyosmani/agent-skills
- **Status:** ready
- **Context:** owner, 2026-11-28, during the `write-documents` benchmark (PR #155). `addyosmani/agent-skills` `evals/README.md` runs three tiers: structural checks in CI; deterministic trigger and routing evals with a TF-IDF description ranker (`run-evals.js --min-rank1 95`); on-demand behavioral evals, a headless `claude` executor in a throwaway git repo graded against `expectations[]` on the stream-json trace, plus `claude plugin eval` cases under `evals/plugin/` with and without the plugin. Its write-ups pin `claude-opus-5-5`. Read only through its README rendering, not its scripts. Owner decision, same day: Sonnet for exploratory runs, Opus for the runs that decide a criterion.
- **Next:** read `evals/README.md`, `run-evals.js` and one `evals/plugin/` case of `addyosmani/agent-skills`, then list what `CONTRIBUTING.md`'s test procedure and `docs/research/2026-11-16-ab-test-harness.md` lack or do differently.
- **Done when:**
  - [ ] a dated research file compares the two procedures, tier by tier, with sources
  - [ ] each idea worth adopting is either applied in a PR or filed as its own task
- **Out of scope:** the runner-fidelity question, task `plugin-eval-fidelity-gap`.

### restructure-contributing: Make CONTRIBUTING.md loadable by section and fill its gaps
- **Status:** ready
- **Context:** owner, 2026-12-06, from a `context-engineering` review of `CONTRIBUTING.md` ([report](docs/research/2026-12-06-contributing-context-review.md), [PR#163](https://github.com/NormandErwan/Claude/pull/163)). The owner chose all three goals: less reading per task (A), the missing rules (B), a structure ready for `slim-claude-md` (C). `context-engineering` left the `skills.txt` core in PR#163: the report says how to load it for this task.
- **Next:** load `context-engineering` per the report's last section, then do the report's order step 1 (index, single governed-file list, misplaced and ambiguous lines, `Skills` section, `skills.txt` core criterion), asking the owner which other gaps recent sessions hit.
- **Done when:**
  - [ ] `CONTRIBUTING.md` opens with an index mapping each task to its sections.
  - [ ] The governed-file list is written once; `CLAUDE.md` cites it.
  - [ ] A `Skills` section holds the `skills.txt` core criterion.
  - [ ] The owner chose where `slim-claude-md`'s moved rules go (report, C2).
  - [ ] Every rewritten rule kept its meaning, checked by an independent review (`CONTRIBUTING.md` `Rule maintenance`).
  - [ ] No `context-engineering` line left in `skills.txt` on `main`.
- **Out of scope:** `Testing a rule change` step 2: `plugin-eval-fidelity-gap` and `runner-rules-real-sessions` rewrite it.

### slim-claude-md: Move situational rules out of CLAUDE.md into documents it cites
- **Status:** ready
- **Context:** owner, 2026-12-06, from the context-reduction session ([PR#163](https://github.com/NormandErwan/Claude/pull/163)). `CLAUDE.md` is about 1,160 words (about 1,500 tokens): the goal is clarity more than size. A rule moved to a cited document loads only when that document is read, so it stops firing by itself: `CONTRIBUTING.md` requires an A/B test for always-on behavior. Candidates: `Bootstrap` (fires at session start or on an install failure) and `Retrospective` (fires on a correction), next to `CONTRIBUTING.md`, which already holds the rule-maintenance rules.
- **Next:** list each `CLAUDE.md` rule with its trigger; mark those whose trigger is rare or tied to one file, and propose to the owner which move out and where.
- **Done when:**
  - [ ] The owner chose which rules move.
  - [ ] Each moved rule has a cited pointer left in `CLAUDE.md`, and its A/B result or the owner's waiver is in its `PROVENANCE.md` row.
  - [ ] `CLAUDE.web.md` stays in step per `CONTRIBUTING.md`.

### consumer-core-exclusion: Let a consumer leave out core skills it never uses
- **Status:** ready
- **Context:** owner, 2026-12-06. `templates/hooks/install-skills.sh` installs this repo's `skills.txt` core in every consumer, and a consumer's own `skills.txt` can only add to it. NormandErwan/Intelligence, a French knowledge base with no code, gets the core's coding skills (`test-driven-development`, `security-and-hardening`, `spec-driven-development`...) in its Skill roster every session without using them. The core's own criterion is `restructure-contributing`'s.
- **Next:** list, per consumer, the core skills it never uses, then propose to the owner a syntax for its `skills.txt` (for example a `-<repo> <skill>...` line) before changing the installer.
- **Done when:**
  - [ ] A consumer's `skills.txt` can name core skills not to install; `templates/hooks/test-install-skills.sh` covers it.
  - [ ] README step 5 documents the syntax.
  - [ ] NormandErwan/Intelligence's `skills.txt` uses it, in a PR on that repo.
- **Out of scope:** which skills belong in the core (`restructure-contributing`).

### wd-heading-anchor-action: Make a new README section say how to change each text the reader can override
- **Status:** ready
- **Context:** owner, 2026-12-09, split from `wd-revision-rules` (NormandErwan/Claude#167). In t8, the section names the `headingAnchor` i18n key but, in 2 of 6 runs on 1.1.1 rules, not how to change it in the site's own `i18n/<language>.yaml` (`evidence.md`, "t8 grader without a word cap, 1.1.2" and "t8 grader on visible behaviour, 1.1.3"). `self-contained` already says what the reader does goes in the document.
- **Next:** first make `reader-actions` decide whether the section must say where to set the translation: its "so they can translate it" is read both ways (on 2026-12-09, three sections that name the key without saying where to set it got PASS once and FAIL twice). Then test one wording on t8 (about $0.65 for 2 runs).
- **Done when:**
  - [ ] t8 `reader-actions` passes 4 of 4 runs and its other graders still pass, results in `evidence.md`
  - [ ] `version` bumped and `SKILLS.md` updated per its header

### uniform-pr-merges: Merge every PR the same way so release notes can be generated from it
- **Status:** ready
- **Context:** owner, 2026-12-13, from NormandErwan/UnityXrefMaps#124 (release notes on each version tag). There, PRs are merged sometimes with a merge commit, sometimes squashed, and carry no type label. So GitHub's generated release notes cannot group them (`.github/release.yml` categories match labels or authors only, not titles), and a commit-based tool such as git-cliff lists each PR's inner commits and the "Merge pull request" commits. PR titles already follow Conventional Commits. For now UnityXrefMaps groups PRs by title regex with `mikepenz/release-changelog-builder-action`.
- **Next:** list the options (squash every PR with its title as the commit subject; label each PR by its Conventional Commit type; both) with what each unlocks (GitHub's native notes, git-cliff), then propose one rule for `git-workflow-and-versioning` to the owner.
- **Done when:**
  - [ ] the rule the owner chose is in `git-workflow-and-versioning` (or `CLAUDE.md`), tested per `CONTRIBUTING.md`
  - [ ] a consumer repository following it can generate grouped release notes with GitHub's native notes or git-cliff, without a title-regex action
- **Out of scope:** changing UnityXrefMaps' release workflow (a task there, once the rule exists).
