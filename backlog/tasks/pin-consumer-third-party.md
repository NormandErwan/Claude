# pin-consumer-third-party: Pin the third-party skills only consumers list
- **Status:** needs owner: which repositories of the `README.md` step 5 table are worth a review
- **Cost:** medium
- **Gain:** medium
- **Context:** `skills-lock.json` pins `addyosmani/agent-skills` for every consumer. The other third-party repositories of the `README.md` step 5 table (`mattpocock/skills`, `aaronontheweb/dotnet-skills`, `anthropics/skills`...) still install at their latest version in the consumers that list them, unreviewed. The installer and the release check handle any repository added to the lock; the check needs release tags, and reports a repository without any as not checked.
- **Next:** list which of these repositories a consumer's `skills.txt` names today, and which publish release tags; then ask the owner which to review and pin.
- **Done when:**
  - [ ] each third-party repository a consumer installs is in `skills-lock.json` after a review, or the owner chose to leave it out
  - [ ] a pinned repository without release tags has an update check (owner, 2026-12-22: at most one alert every 30 days for a repository followed on its main branch)
