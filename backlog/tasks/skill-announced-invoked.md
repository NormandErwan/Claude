# skill-announced-invoked: Invoke every skill named in the opening "Skills" line before acting
- **Status:** ready
- **Blocked by:** plugin-eval-fidelity-gap
- **Cost:** high
- **Gain:** high
- **Context:** two Blogpaper sessions on 2026-12-05 and 2026-12-07 named skills (`write-french`, `hugo-theme`, `verify-sources`) in their opening line and never invoked them (`RETROSPECTIVE.md`, 2026-12-07). Owner approved the change (D9) on 2026-12-07, in its own PR. It extends the `Behavior` rule "New request... invoke each skill... Name them all in one line", always-on behaviour: `CONTRIBUTING.md` asks for an A/B test before merging, and `CLAUDE.web.md` changes in the same commit.
- **Next:** draft the wording with `write-prompt`, then a 1-2 run baseline pilot with casebook `test-rule-change`.
- **Done when:**
  - [ ] the A/B result and its cost are in the commit message and the rule's `PROVENANCE.md` row
  - [ ] `CLAUDE.md` and `CLAUDE.web.md` carry the same wording
