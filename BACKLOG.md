# Backlog

Work not done yet, one file per plan or task under `backlog/`. Format and rules: the `backlog` skill.

## Conventions

- Tracker: backlog/
- New tasks: add without asking
- Finished task: delete its section
- Finished plan: delete its section
- Owner steps: on
- Extra fields: Cost: low|medium|high (low: no eval run; medium: eval runs of about $3 or less; high: an A/B test or an open-ended investigation), Gain: low|medium|high (high: a situation met often, or a rule or skill that acts in every session; medium: an occasional situation, one repository or one skill; low: a narrow case), Spent: text (see `Budget`), Objective: 1-ship-skills|2-make-visible|3-rules-in-casebook|4-rule-testing (plans only; defined in NormandErwan/claude-casebook `BACKLOG.md` `## Objectives`)
- Ids: slug
- Plan fields: Decisions, Out of scope, Open questions
- Order: `## Order` is a numbered list of links, every line starting with `1.` (GitHub numbers them), so a rank change moves one line. It lists the plans by `Objective` (1 first), then by their best-ranked `ready` task, a plan whose tasks block another plan's coming first; then the unplanned tasks. In a plan's `Tasks` list, a task comes after the tasks it is blocked by; Gain/Cost (low 1, medium 2, high 3) orders the rest, highest first; ties by higher Gain, then `ready` before other statuses, then the previous order. Recompute both when a task is added, finished or dropped.
- Budget: 75 % of the owner's weekly usage limit goes to this repository and NormandErwan/claude-casebook. Each session asks the owner for the weekly gauge at its start and end, and adds to the task's `Spent`: `+<n> % weekly (<sessions> sessions, ~<minutes> min, ~<tool calls> tool calls); evals: <runs> runs (<cases> cases x <arms> arms x <repeats>), <model>, $<plugin eval total>`. The gauge counts everything run in the window, so a session run beside others says so.

## Order

1. [ship-write-documents](backlog/plans/ship-write-documents.md)
1. [skill-content](backlog/plans/skill-content.md)
1. [installer](backlog/plans/installer.md)
1. [release-notes](backlog/plans/release-notes.md)
1. [publish-skills](backlog/plans/publish-skills.md)
1. [ledgers-to-casebook](backlog/plans/ledgers-to-casebook.md)
1. [rule-test-practice](backlog/plans/rule-test-practice.md)
1. [rules-fire-reliably](backlog/plans/rules-fire-reliably.md)
1. [behavior-rules](backlog/plans/behavior-rules.md)

Unplanned tasks:

1. [blind-removal-draw](backlog/tasks/blind-removal-draw.md)
1. [judge-blind-removal](backlog/tasks/judge-blind-removal.md)
1. [report-subagent-decisions](backlog/tasks/report-subagent-decisions.md)
1. [check-access-before-offering](backlog/tasks/check-access-before-offering.md)
