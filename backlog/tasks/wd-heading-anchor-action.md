# wd-heading-anchor-action: Make a new README section say how to change each text the reader can override
- **Status:** ready
- **Cost:** medium
- **Gain:** low
- **Context:** owner, 2026-12-09, split from `wd-revision-rules` (NormandErwan/Claude#167). In t8, the section names the `headingAnchor` i18n key but, in 2 of 6 runs on 1.1.1 rules, not how to change it in the site's own `i18n/<language>.yaml` (`evidence.md`, "t8 grader without a word cap, 1.1.2" and "t8 grader on visible behaviour, 1.1.3"). `self-contained` already says what the reader does goes in the document.
- **Next:** first make `reader-actions` decide whether the section must say where to set the translation: its "so they can translate it" is read both ways (on 2026-12-09, three sections that name the key without saying where to set it got PASS once and FAIL twice). Then test one wording on t8 (about $0.65 for 2 runs).
- **Done when:**
  - [ ] t8 `reader-actions` passes 4 of 4 runs and its other graders still pass, results in `evidence.md`
  - [ ] `version` bumped and `SKILLS.md` updated per its header
