---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the "Upload only what you need" section, before its code block. It covers two subjects: (a) what restores use and how long backups are kept, and which folders are never restored (cache and build); (b) that the agent uploads every file by default, and the option that stops it. PASS if (a) and (b) sit in separate paragraphs or list items, and the text says how they connect: that cache and build folders get uploaded although never restored (a short mention of them inside (b), such as "cache and build folders included", counts as the link, not as mixing). FAIL if one paragraph or list item carries both subjects, if the link is left for the reader to infer, or if either subject is missing.
