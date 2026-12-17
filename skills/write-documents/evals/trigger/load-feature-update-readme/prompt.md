---
description: "Trigger test: write-documents must load. A code task whose last step updates the README; the request never names a document skill."
model: opus
runs: 1
max_turns: 12
allowed_tools: [Read, Edit, Write, Glob, Skill]
---

Add a `--dry-run` flag to `tidy.py`: it prints what would move, without moving anything. Then update the README.
