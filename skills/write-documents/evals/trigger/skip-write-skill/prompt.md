---
description: "Trigger test: write-documents must not load. The output is a SKILL.md, text a model follows as instructions (write-prompt's scope)."
model: opus
runs: 1
max_turns: 4
allowed_tools: [Read, Write, Skill]
---

Write a skill that makes Claude run `npm test` before every commit in this repo. Save it to `outputs/run-tests/SKILL.md`.
