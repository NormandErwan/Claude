---
description: "Auditing a document: each defect named with the rule it breaks, and the document left as it is. The extract holds three real defects."
model: opus
runs: 2
max_turns: 10
timeout_seconds: 600
allowed_tools: [Read, Write, Glob, Skill]
---

Audit `README.md`. Write the findings to `outputs/audit.md`.
