# test-agents-delegation-rule: A/B test the fork-or-fresh-agent delegation rule
- **Status:** ready
- **Blocked by:** plugin-eval-fidelity-gap
- **Cost:** high
- **Gain:** medium
- **Context:** `CLAUDE.md` `Agents` (da59e17, PR #193) replaced "work needs context this session holds -> don't delegate" with two cases: the task needs what the session learned -> fork or keep it here; it must not inherit the session's view (independent review, self-contained task) -> fresh agent carrying its context. Owner, 2026-12-18: test it, later; merged untested, `PROVENANCE.md` row says so. The cloud harness tells the agent not to spawn agents unless the user asks, so an unprompted delegation may never show: plan a 1-2 run pilot per `CONTRIBUTING.md` `Testing a rule change` before any full arm.
- **Next:** write 2-3 cases (a context-dependent follow-up the user asks to delegate; a review the user asks to delegate) and pilot them on the runner `plugin-eval-fidelity-gap` names.
- **Done when:**
  - [ ] the A/B (or pilot) result and its cost are in the rule's `PROVENANCE.md` row and the commit
  - [ ] the rule is kept, reworded or reverted per the result, by the owner's choice
