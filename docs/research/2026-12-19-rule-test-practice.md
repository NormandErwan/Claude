# When a rule change is worth a staged test

For `BACKLOG.md` task `rule-test-research` (plan `rule-test-practice`). Reader: the owner, and
the session that rewrites `CONTRIBUTING.md` "Testing a rule change" (task
`contributing-test-rewrite`). Scope: tests of `CLAUDE.md` and `CLAUDE.web.md` rules; skill tests
are out.

## Terms

- **Staged test**: the agent runs on a prepared copy of a repository (the *fixture*) with a written
  prompt, outside any real session.
- **Arm**: one version of the rules a staged test runs. The *baseline* arm has the current rules;
  the other arm has the change.
- **Baseline pilot**: 1-2 runs of the baseline arm alone, to see whether the fixture shows the
  defect at all.
- **A/B test**: both arms run on the same cases, several times each, and the results are compared.
- **Runner**: the program that runs a staged test. `claude -p` is Claude Code run headless from the
  shell. `plugin eval` is `claude plugin eval`, driven by casebook `test-rule-change`'s
  `test-rule-change.py`.
- **Replay**: a staged test whose prompt is a real conversation's turns up to the failure, followed
  by the turn where the rule failed. Hamel Husain calls it "N-1 testing" [8].
- **Observation**: a `test-run` row in `RETROSPECTIVE.md` naming a criterion and a horizon (for
  example "next 5 sessions"); the owner judges it from real sessions when the horizon is reached.

## Answer

Ask, in this order, where the defect's trigger lives:

1. **The rule must always hold, and was still missed after one rewording** -> a hook, not another
   test of the wording. Claude Code's docs say the same of a line still missed after emphasis is
   added [4]; the "one rewording" threshold is this file's proposal.
2. **A real transcript of the failure exists** -> a replay, with and without the rule. Evidence:
   the only defect that needed earlier turns and still reproduced here came from a replay of five
   real turns (2026-11-22, 4 defects in 10 runs without the rule, none in 10 with it).
3. **One prompt can state the trigger** (an owner opinion, a session start, a request to build a
   script) -> a baseline pilot, then an A/B test if the pilot shows the defect. Evidence: 9 of the
   11 such baselines in this repo showed the defect; one was partial, and one showed it only on
   `claude -p`, a runner fault (inventory below).
4. **Otherwise** (the trigger is a state of the agent's own session: its context size, its own
   claims, an objection to its own plan) -> an observation. Evidence: 3 single-turn pilots of such
   rules found no defect the change fixed, in 44 runs costing $26.06 (inventory below). This is
   evidence against staging, not evidence that observation works: the 13 observation rows still
   awaiting a verdict will show that (task `judge-due-observations`).

The order replaces the current trigger of `CONTRIBUTING.md` (always-on behavior, or a rule gating
push, PR or deletion). A rule's reach does not tell whether a staged test can show its defect; where
its trigger lives does. A gating rule goes through the same order: "push this branch" is a trigger
one prompt can state.

Three cases the order settles:

- A change of wording alone, with no new behavior -> an observation.
- A trigger only partly stated in the prompt (the 2026-11-08 skill-scan test: some cases one
  prompt, some needing earlier turns) -> split the cases, each taking its own step.
- A baseline pilot that shows the defect, but whose effect is too small or noisy to read in 3-10
  runs per arm -> an observation. No source gives a trial count; this repo cannot pay for the
  dozens of runs a small effect needs.

Two stop rules follow:

- **A baseline pilot that shows no defect ends the staged test.** Rebuild the fixture only with a
  new fact about why it missed the trigger. Anthropic: a 0% pass rate over many trials "is most
  often a signal of a broken task" [1].
- **Keep each case that showed its defect as a regression case.** This is a reading of Anthropic's
  "costs are visible upfront while benefits accumulate later" [1]: a case run once pays its
  fixture's cost once. This repo has no regression suite yet.

## The repository's own record

Compiled on 2026-12-19 from the `test-run` rows of `RETROSPECTIVE.md` (R), the rows of
`PROVENANCE.md` (P), and the evidence they link. A subagent compiled it. Figures marked ✓ were
checked against their source by hand; the others were not, and the counts in "Answer" rest partly
on them.

"Trigger in prompt" says whether the single staged prompt stated the event the rule reacts to.
"Baseline defect" is what the baseline arm showed.

| Date | Rule | Runner | Cost | Trigger in prompt | Baseline defect | Outcome | Source |
|---|---|---|---|---|---|---|---|
| 2026-10-10 | plan critique step of the then `Every turn` rules | `claude -p` | ~$2.3 | yes | 5 defects in 4 replies | 4 runs per arm decided nothing | R 2026-10-10 |
| 2026-10-11 | same, 3 arms | `claude -p` | $6.38 | yes | 10 defects in 8 replies | one new wording applied | R, P 2026-10-11 |
| 2026-10-11 | test-axis rewrite, then rerun | `claude -p` | ~$4.0 | yes | partial | one pointer retired | R 2026-10-11 |
| 2026-10-12 | plan critique, boundary-case clause | `claude -p` | ~$2.4 | yes | 4 defects in 9 replies | dropped: the clause rarely fired | R 2026-10-12 |
| 2026-10-20 | session started outside a repository | not recorded | ~500k tokens | yes | 2/2 | kept | R, P 2026-10-20 |
| 2026-10-23 | `Retrospective` line causing a refusal | not recorded | not recorded | yes | 3/3 refused | line removed | R 2026-10-23 |
| 2026-10-24 | hook installs `skills.txt` skills | `claude -p` | ~$0.36 | yes | 4/4 | changed | P 2026-10-24 |
| 2026-10-25 | `search-first` before options | `claude -p` | ~$6.5 | yes | 3/3 no search | adopted | P 2026-10-25 |
| 2026-11-06 | claims beyond evidence | `claude -p` | $9.44 ✓ | no | 0/18 ✓ | dropped | R 2026-11-06 ✓ |
| 2026-11-06 | objection first | `claude -p` | $12.89 ✓ | no | 0/16 ✓; one case 2/2, failed by the new arms too ✓ | dropped | R 2026-11-06 ✓ |
| 2026-11-08 | scan skills before acting | `claude -p` | ~$8.40 | partly | partial | adopted, some rules kept | P 2026-11-08; `docs/research/2026-11-08-skill-scan-cases.md` |
| 2026-11-22 | owner opinion without a reason (2 probes) | `claude -p` | $7.67 | yes | 3/3, then 3/3 | carried to the 2026-11-23 A/B | R 2026-11-22; `docs/evidence/opinion-probe/` |
| 2026-11-22 | keep the latest recommendation (drift) | replay, then `plugin eval` | $10.27 | no; 5 real turns replayed | 1/5, 2/5, then 4/10 ✓ | adopted: 0/10 defects with the rule ✓ | R, P 2026-11-22; `docs/evidence/drift-probe/` |
| 2026-11-23 | owner opinion without a reason | `plugin eval` | $5.22 ✓ | yes | 5/5 ✓ | asks the reason in 0/5 -> 5/5 runs ✓; kept | R 2026-11-23; `docs/evidence/opinion-probe/ab-2026-11-23/compare.md` |
| 2026-11-26 | `verify-sources` gate | `plugin eval` | $4.61 | no | 1/1 and 0/1 | paused by the owner | `docs/research/2026-11-26-verify-sources-not-firing.md` |
| 2026-11-27 | dated names, three runners | `plugin eval`, `claude -p`, real sessions | ~$5.6 | yes | 0/24, 6/6, 0/8 | runner fault; no change | `docs/evidence/dated-notes/ab-2026-11-27/README.md` |
| 2026-12-18 | `Agents` delegation and handoff lines | `claude -p` | $3.73 ✓ | no | 0/8 ✓ | A/B waived, kept on observation | `docs/evidence/delegate-raw-reads/pilot-2026-12-18/grades.md` ✓ |

Left out: tests with no baseline arm (2026-08-30, 2026-09-29) and mechanical checks (2026-10-24
fork probe, 2026-10-28 installer, 2026-11-16 trigger test).

What the record shows:

- **Session-state defects did not reproduce in one turn.** The two 2026-11-06 pilots and the
  2026-12-18 pilot staged, in one turn, defects first seen in long sessions. They ran 44 times
  (18 + 18 + 8): the only case that failed, twice, failed under the new wordings too.
- **The R 2026-11-06 row names the cause.** It describes a defect that "needs a prior turn" a
  single-turn run cannot hold ✓.
- **Those three pilots cost 29% of the spend.** The 15 rows with a dollar figure total $89.8; the
  three pilots cost $26.06 of it. Two rows (2026-10-20, 2026-10-23) record no dollar figure.
- **Fixtures broke in at least 7 of the 17 tests.**
  - Arms loaded the wrong `CLAUDE.md` (2026-10-10, 2026-10-23, 2026-11-26).
  - A fixture clone leaked earlier replies, and a visible budget cap was quoted by every reply
    (2026-11-22).
  - An LLM grader gave 5 false passes in 5, overruled by a hand read (2026-11-23).
  - A hook pointed at the wrong directory (2026-12-18).
- **Most rule changes were not staged at all.** Since 2026-10-10, about 20 `PROVENANCE.md` rows
  record a waived test, and about 20 `test-run` rows put a change on observation.

These are 17 tests on mixed runners and graders, with 1 to 10 runs per arm. The split between
prompt-stated and session-state triggers fits every case but the two partial ones; it is a working criterion, not a
measured result.

## What practitioners do

All pages fetched on 2026-12-19 by a subagent. Quotes marked ✓ were checked against the page a
second time.

**Start from real failures.** Anthropic: "20-50 simple tasks drawn from real failures is a great
start" ✓ [1]. Hamel Husain calls error analysis, reading real traces and classifying their failures,
"the single most valuable activity in AI development" [7]. Shankar et al. found that grading
criteria emerge from reading outputs [10].

**Offline tests are one layer, not the gate.** Anthropic layers "automated evals for fast
iteration, production monitoring for ground truth, and periodic human review for calibration" [1].
It adds that "Claude Code started with fast iteration based on feedback from Anthropic employees
and external users" ✓ [1].

**Large effects show with few cases.** "A prompt tweak might boost success rates from 30% to 80%
... you can spot changes with just a few test cases" ✓ [2]. That example is a multi-agent system's
prompt, not a rule file. Runs vary "even with identical prompts" [2]. τ-bench, an agent benchmark,
measured that agents succeed on all 8 tries of a retail task less than 25% of the time [11].

**The eval must behave like production.** The agent in the eval should work "roughly the same as
the agent used in production", without the environment adding failures [1].

**Replay the real conversation.** Hamel Husain: "provide the first N-1 turns of a real conversation
and test what happens next" ✓, and "Use a multi-turn test only when the failure depends on
conversation context" [8]. LangSmith, an eval platform, turns production traces into test examples
[12].

**Test only what will be iterated on.** Hamel Husain: "Focus automated evaluators on failures that
persist after fixing your prompts" ✓, and "There are no bright-line rules" ✓ [8]. OpenAI leans the
other way: "Evaluate early and often" [5].

**Instruction files are checked by loading, not by A/B.**
- Claude Code's memory docs troubleshoot a missed instruction with `/context`, a more specific
  wording and a conflict check, and warn of "no guarantee of strict compliance" [3].
- Its best-practices page: "If you keep adding emphasis to a CLAUDE.md line and Claude still misses
  it, that's a sign the line belongs in a hook" ✓ [4].
- Codex checks that `AGENTS.md` loaded by asking the agent to echo it [6].
- GitHub Copilot shows the instruction file among a reply's references [9].

None of these four pages describes a behavioural test of an instruction file.

**Disagreements and gaps.** Anthropic's skill-authoring guide asks for evaluations before a skill
is written [13]; its two Claude Code pages above ask for none before a `CLAUDE.md` edit. No source
gives a dollar or trial-count threshold, or addresses always-on rules whose trigger is rare.

## Sources

1. Anthropic, "Demystifying evals for AI agents":
   https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents
2. Anthropic, "How we built our multi-agent research system":
   https://www.anthropic.com/engineering/multi-agent-research-system
3. Claude Code docs, memory: https://code.claude.com/docs/en/memory
4. Claude Code docs, best practices: https://code.claude.com/docs/en/best-practices
5. OpenAI, evaluation best practices:
   https://developers.openai.com/api/docs/guides/evaluation-best-practices
6. OpenAI Codex, `AGENTS.md`: https://learn.chatgpt.com/docs/agent-configuration/agents-md
7. Hamel Husain, "A field guide to rapidly improving AI products":
   https://hamel.dev/blog/posts/field-guide/
8. Hamel Husain and Shreya Shankar, evals FAQ: https://hamel.dev/blog/posts/evals-faq/
9. GitHub Copilot, repository custom instructions:
   https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions
10. Shankar et al., "Who Validates the Validators?": https://arxiv.org/abs/2404.12272
11. Yao et al., "τ-bench": https://arxiv.org/abs/2406.12045
12. LangSmith, evaluation concepts: https://docs.langchain.com/langsmith/evaluation-concepts
13. Anthropic, skill authoring best practices:
    https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
