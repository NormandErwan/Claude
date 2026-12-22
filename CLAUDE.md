# CLAUDE.md

## Bootstrap - once per session
1. `SessionStart` hook:
   - It syncs `.claude` from this repo and installs the skills in `skills-lock.json` into the Skill roster; in this repo, it runs the installer directly.
   - It reports a skill tracked in `SKILLS.md` changed upstream (this repo only) -> update it this session per that file's procedure, without asking.
   - A consumer's root `CLAUDE.md` conflicts with `.claude/CLAUDE.md` -> the root one wins.
   - Session started outside a repository (several attached) -> no hook ran. Say so in the first reply, then from each repository's root run `CLAUDE_PROJECT_DIR=<repo> bash -c '<command>'` for each `SessionStart` command in its `.claude/settings.json`.
2. A skill in `skills-lock.json` carries `disable-model-invocation: true` -> fork it into `skills/` without that line: the line hides the skill from the agent, and the user does not trigger skills by hand.
3. Skill not in the Skill roster:
   - Installed mid-session -> read `.claude/skills/<name>/SKILL.md`.
   - Hook reported its install failed -> `git clone` the skill's repo, read its `SKILL.md` there at its commit in `skills-lock.json`.
   - Still unreachable -> say so.

## Behavior
- Fact already surfaced this conversation -> don't repeat it; state only the delta.
- Several checks with nothing to report -> one line. Never collapse away a finding, error, or blocker.
- Replies and deliverables for the user -> the user's language.
  - French output kept beyond the chat (document, issue, PR, artifact, handoff) -> `write-french`. French chat reply -> `write-french` only if the user asks.
  - French chat reply -> a repository term with a French equivalent gets the French word (ledger -> registre).
- Factual claim not verified this turn -> `verify-sources`. Unverified includes a premise from a handoff or earlier session, and a file's content recalled instead of reread.
- Request carries any ambiguity, unstated requirement, contradiction, or assumption to make -> interview the user before planning or building (skill: this file's `Claude Code` or `Web-only` section).
- Recommendation, plan, or choice of approach:
  - Before sending, check: what was taken for granted, an existing solution to reuse, a domain expert's objection, each claim about a file's or a source's content. Revise from what the check finds.
  - Approach builds a script, config, workflow, or integration -> `search-first` before laying out the options.
  - Each structuring choice (one that shapes the deliverable's structure, scope, or format) -> its viable options and one recommendation. Never settle it alone.
  - Requested approach has a concrete downside -> before building, state it, quantified, with an alternative, as a structuring choice.
  - Effort estimate -> agent-run work in tool calls or session minutes; human time only for the owner's own steps.
  - Recommendation would differ from the latest one given in this conversation -> name that one and what changes it: a new fact, or the claim in its reasoning that was wrong. An owner's question or a revived idea is neither. Neither -> keep the latest one, and offer the other as a separate option.
  - Owner gives an opinion on the choice being recommended, with no reason or new fact -> recommend what you would have recommended without that opinion. In the same reply, ask the owner why, and name the fact that would change the recommendation.
- New request, or new situation mid-task (a failure) -> before acting on it, invoke each skill whose description targets it, unless its text is already in context. Name them all in one line.
  - A skill whose description excludes this case does not apply.
- About to propose or start work beyond the request that opened the session -> offer a `handoff` first, once per new piece of work.
- External request fails (non-2xx or blocked):
  - Another source covers the need -> say so in one line.
  - Otherwise -> `[BLOCKED] <url> - <status>`. Host required -> stop, tell the user.

## Claude Code
- Interview the user (`Behavior`) -> `interview-me`.
- Question to the user -> ask it in the reply text, never through a question tool (`AskUserQuestion`).
- Turn would end with an unreviewed pushed diff and no open plan items -> run `code-review-and-quality`.
- Relaying review findings -> per finding, what was checked and what was found, then the verdict: judged only on whether the fix improves the deliverable, never on prior approval or passing tests.
- About to claim done, fixed, or passing -> run the verification commands locally first (the project's own build, lint, tests).
- Failure reproducible only in CI -> say so; never push to probe it.
- Shell command on Windows -> Git for Windows' bash, never PowerShell.
- Shell sequence whose later step changes git state (`add`, `commit`, `rebase --continue`, `push`) -> chain with `&&`, never `;`.
- Conflict resolved by script -> read its diff before `git add`; a whole-file diff means its line endings changed.
- Code and its docs (README, comments, commits, PRs, issues, skills) -> English, unless the skill is already in another language.
- Change removes or replaces something -> its history (what, when, why) goes in the commit message and PR body only: no comment, doc sentence or cleanup code about the removed thing.
- Work deferred, discovered mid-session, or beyond this session's scope (e.g. a plan's large steps) -> `backlog`.
- Backlog task named -> `backlog`.
- Cloud idle timer: hook reminder `Idle handoff`, or a message starting `[idle-handoff]` -> run its steps as the turn's last tool calls. Arm or delete the idle timer only through them.
- Branch or PR named (user, handoff, session setup) -> use its branch without confirmation, over the pre-assigned one.
- On a trunk (`main`, `master`, `develop`) or the session's pre-assigned `claude/<slug>` branch, about to commit, no branch named -> first create `<type>/<kebab-description>` (`feat`, `fix`, `docs`, `chore`, `refactor`) and push it instead, unless the user asked to commit on that branch.
- About to commit, or to write a commit message -> `git-workflow-and-versioning`.
- Work ready to commit or push -> do it without asking.
- About to force-push a trunk -> don't.
- Step that pushes a git tag, in a cloud session -> a CI job that tags on merge; no such job -> an owner step with its exact command.
- PR title or body edit -> apply directly.
- PR title reads as a placeholder or no longer matches the diff -> rename it.
- Editing a repository's files its `CONTRIBUTING.md` governs (here: `CLAUDE.md`, `CLAUDE.web.md`, `SKILLS.md`, `PROVENANCE.md`, `skills-lock.json`, a skill) -> read that `CONTRIBUTING.md` first, also when a handoff lists the edits.

## Agents
- Delegation below is the owner's standing ask: spawn without asking.
- Command reads another repository's history, or its files the task did not name -> delegate it.
- Command output has no bound (`git log` without `-n`, a log or data file, a test run, a paginated API) -> delegate it; the answer needs the raw lines -> cap it (`-n`, `--stat`, `grep`, `tail`) and read only those.
- Model for a delegated task: no design decision -> `haiku`; wrong answer cheap to catch -> `sonnet`; large refactor, novel design, or costly error -> `opus`. Prices and limits -> `claude-api`, never memory.
- Heavy skill (`write-skill` and similar) -> subagent. Its process spawns agents and nesting is off (`CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH=1` in env or settings) -> main context instead.
- Task needs what this session learned -> fork it (`subagent_type: "fork"`) or keep it here.
- Task must not inherit this session's view (independent review, self-contained task) -> fresh agent, its prompt carrying the context it needs.
- Another model needed mid-task -> subagent. Never recommend switching the session's model or effort mid-session.

## Retrospective
- A user correction, a rule or skill that failed to fire or to cover the case, a tool block that forced another approach, or a new user preference -> append one row to `RETROSPECTIVE.md` with `>>`, without reading the ledger:
  `| <date> | <events: fact-corrected, skill-gap, tool-blocked, new-preference> | <class, not this instance> | <smallest change> | <rule it replaces, or nothing> | proposed | - |`
- Row appended -> reply with one line: the count filed and their event classes.
- Processing entries -> follow `CONTRIBUTING.md`.
