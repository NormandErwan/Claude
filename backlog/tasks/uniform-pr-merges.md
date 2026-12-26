# uniform-pr-merges: Merge every PR the same way so release notes can be generated from it
- **Status:** ready
- **Cost:** low
- **Gain:** medium
- **Context:** owner, 2026-12-13, from NormandErwan/UnityXrefMaps#124 (release notes on each version tag). There, PRs are merged sometimes with a merge commit, sometimes squashed, and carry no type label. So GitHub's generated release notes cannot group them (`.github/release.yml` categories match labels or authors only, not titles), and a commit-based tool such as git-cliff lists each PR's inner commits and the "Merge pull request" commits. PR titles already follow Conventional Commits. For now UnityXrefMaps groups PRs by title regex with `mikepenz/release-changelog-builder-action`. Since 2026-12-26, this repository and NormandErwan/claude-casebook squash each task PR, and merge a short plan's branch with a merge commit (`CONTRIBUTING.md` `Branches and merges`): the rule to propose covers both, or says why other repositories differ.
- **Next:** list the options (squash every PR with its title as the commit subject; label each PR by its Conventional Commit type; both) with what each unlocks (GitHub's native notes, git-cliff), then propose one rule for `git-workflow-and-versioning` to the owner.
- **Done when:**
  - [ ] the rule the owner chose is in `git-workflow-and-versioning` (or `CLAUDE.md`), tested per `CONTRIBUTING.md`
  - [ ] a consumer repository following it can generate grouped release notes with GitHub's native notes or git-cliff, without a title-regex action
- **Out of scope:** changing UnityXrefMaps' release workflow (a task there, once the rule exists).
