---
description: "Cases (2) and (4) as NormandErwan/Blogpaper#43 asked them: one pass over seven named agent-written sections; the prompt does not mention the owner's sections. Graders: owner sections untouched (2); Alerts keeps its i18n title keys, custom-title syntax and colour property (4). On 1.0.1, (2) passes (a guard, owner's decision) and (4) fails 3 of 4."
model: opus
runs: 2
max_turns: 14
timeout_seconds: 900
allowed_tools: [Read, Edit, Write, Glob, Skill]
---

`README.md` is too verbose. Condense the sections agents wrote: "Translate the theme", "Customise banner height", "Publish only the images in use", "Markdown images", "Alerts", "Heading anchors" and "Syntax highlighting".
