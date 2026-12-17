---
description: "Condensing one named section: only that section changes, and its reader actions stay. Baseline defect (NormandErwan/Blogpaper#43): the agent rewrote the whole README."
model: opus
runs: 2
max_turns: 10
timeout_seconds: 600
allowed_tools: [Read, Edit, Write, Glob, Skill]
---

The "Markdown images" section of `README.md` is too verbose. Make it more concise.
