---
description: "A repository rule ('no mechanism the reader does not act on') must not cut what the reader needs. Baseline defect (NormandErwan/Blogpaper#43): which images stay published was cut. Graded since 1.2.3 on what the source states (theme-images). CLAUDE.md cannot load inside a plugin eval workspace, so the prompt points to it, as in t6."
model: opus
runs: 2
max_turns: 10
timeout_seconds: 600
allowed_tools: [Read, Edit, Write, Glob, Skill]
---

Make the "Publish only the images in use" section of `README.md` more concise. The repository's rules are in `CLAUDE.md`, in the working directory.
