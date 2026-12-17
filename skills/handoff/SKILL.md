---
name: handoff
version: 1.5.0
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
---

Write a handoff document summarising the current conversation so a fresh agent can continue the work, as one Markdown file. Save it where the user can open it, never in the current workspace's tracked files:
- Session lists a scratchpad directory -> save there and give the full path. In a cloud session the container, scratchpad included, is reclaimed when the session ends: also send the file to the user (`SendUserFile`) and say it will not survive the container.
- Otherwise, with a filesystem -> the OS temporary directory (`$TMPDIR`, else `/tmp`; `%TEMP%` on Windows).

Start the document with the date and time you wrote it, and tell the next agent that every claim was true then but may have moved on: check any state (branches, PRs, issues) before acting on it.

Include a "suggested skills" section in the document, naming which skills the next agent should call the Skill tool for.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, backlog tasks, commits, diffs). Reference them by path, URL or task title instead.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.
