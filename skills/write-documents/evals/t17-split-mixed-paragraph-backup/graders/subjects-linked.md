---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the "Upload only what you need" section. It covers two subjects: (a) what restores use and how long backups are kept, and that cache and build folders are never restored; (b) that the agent uploads every file by default, and the option that stops it. Each subject, or each part of it, may appear anywhere in the section, in any order. PASS if both subjects are present and the text states how they connect: the cache and build folders, never restored, get uploaded by default. That link must be written as words saying those folders are among what gets uploaded ("including", "those folders too", "so those folders end up"). Without such words, two statements joined by "but" or "though" leave it to infer. With them, a "but" or "though" in the same sentence does not matter. One sentence may carry both subjects when it states that link, for example "the agent uploads every file by default, including cache and build folders, which are never restored". FAIL if the link is left for the reader to infer (one sentence says cache and build folders are never restored, another that the agent uploads every file, and nothing says those folders are among them), or if either subject is missing.
