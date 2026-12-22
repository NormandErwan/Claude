# judge-due-observations: Close the test-run observations whose horizon has passed
- **Status:** ready
- **Cost:** low
- **Gain:** medium
- **Context:** found 2026-12-17: 11 `test-run` rows in `RETROSPECTIVE.md` still read `proposed`, the oldest from 2026-11-22, each with a horizon of 3 to 5 sessions. No task judges them, so a rule under observation is never confirmed or reverted. Sessions in other repositories count toward some horizons (Blogpaper, Intelligence).
- **Next:** for each `proposed` `test-run` row, list the sessions its criterion covers (PRs and commits since its date, here and in the consumer repositories it names), then mark it met, failed or not yet due; give the owner the rows only they can judge, with the evidence.
- **Done when:**
  - [ ] each due `test-run` row reads its outcome, with the sessions or PRs that support it
  - [ ] each failed observation has a task here or the owner's decision in its row
