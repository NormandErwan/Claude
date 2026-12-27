# report-subagent-decisions: Make a subagent's decisions reach the owner
- **Status:** ready
- **Cost:** high
- **Gain:** medium
- **Context:** NormandErwan/claude-casebook `casebook/retrospective.md` row 2026-12-20 (new-preference, skill-gap), accepted by the owner on 2026-12-27; user: "j'ai manqué de visibilité sur les retours des sous-agents, et des décisions ont été prises sans moi". In casebook PR #50, a subagent passed its $3 cap ($3.29), spent $0.51 more and changed a skill after the run; the owner learned it from the PR body. On 2026-12-21, another re-ran a paid case at the edge of its brief. `CLAUDE.md` `Agents` says when to delegate and to which model, not what a brief allows or what comes back. The rule would be always-on, so it needs an A/B test or the owner's waiver.
- **Next:** draft the lines for `CLAUDE.md` `Agents` with `write-prompt`: the brief lists the decisions the subagent may take; a decision outside it, or a cap reached, stops the subagent and goes to the owner; the reply to the owner names what was decided. Show them to the owner with their critical analysis.
- **Done when:**
  - [ ] the rule is in `CLAUDE.md` with its test or waiver in its `PROVENANCE.md` row, or dropped with the owner's reason
  - [ ] the casebook row has its outcome: the PR that carries the rule, or `no change` with the reason
- **Out of scope:** a cost cap enforced by the eval script.
