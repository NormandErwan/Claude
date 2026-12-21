# Backlog

Work not done yet, one file per plan or task under `backlog/`. Format and rules: the `backlog` skill.

## Conventions

- Tracker: backlog/ (one folder per plan: `backlog/<plan>/<plan>.md`, its tasks in `backlog/<plan>/<task>.md`; tasks in no plan in `backlog/_unplanned/`; a task in several plans lives in the folder of the first plan that lists it, the others cite its id)
- New tasks: add without asking
- Finished task: delete its section
- Finished plan: delete its section
- Owner steps: on
- Extra fields: Cost: low|medium|high (low: no eval run; medium: eval runs of about $3 or less; high: an A/B test or an open-ended investigation), Gain: low|medium|high (high: a situation met often, or a rule or skill that acts in every session; medium: an occasional situation, one repository or one skill; low: a narrow case)
- Order: `## Order` lists the plans, and each plan its tasks, sorted by Gain/Cost (low 1, medium 2, high 3), highest first; ties by higher Gain, then `ready` before other statuses, then the previous file order. A plan ranks by its best-ranked `ready` task.
- Ids: slug
- Plan fields: none

## Order

repo-tooling
skill-content
rule-test-practice
write-documents-revisions
publish-skills
rules-fire-reliably
behavior-rules
