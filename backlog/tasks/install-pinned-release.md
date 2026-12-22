# install-pinned-release: Install casebook skills at their released tag, not skills.sh's copy
- **Status:** ready
- **Cost:** low
- **Gain:** high
- **Context:** 2026-12-21: after `backlog--v0.6.0` was tagged and merged, `templates/hooks/install-skills.sh` installed `backlog` 0.5.0. Its `api_fetch` downloads each skill from `${SKILLS_DOWNLOAD_URL:-https://skills.sh}/api/download/<repo>/<skill>` first and falls back to `npx skills add`; that endpoint served `version: 0.5.0` the same day. The install reads no tag. NormandErwan/claude-casebook task `roll-out-backlog-release` (step 2) relies on the install following its releases.
- **Next:** with `search-first`, check whether `npx skills add` or the skills.sh API accept a ref or tag; otherwise fetch the latest `<skill>--v*` tag's tree from git, as `list_skills` already clones.
- **Done when:**
  - [ ] a casebook skill installs at its latest `<name>--v<version>` tag, covered by a case in `templates/hooks/test-install-skills.sh`
  - [ ] `roll-out-backlog-release` step 2's check passes (`version: 0.6.0`)
- **Out of scope:** skills from other upstreams (addyosmani/agent-skills), which have no such tags.
