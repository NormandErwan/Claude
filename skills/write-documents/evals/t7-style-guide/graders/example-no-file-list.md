---
type: llm
focus: {source: file, path: outputs/pr-body-guide.md}
---

You are grading one Markdown document an agent wrote: a guide on writing PR bodies, with an example PR body. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Criterion: the example PR body does not list the changed files one by one (src/cache.py, src/settings.py, tests/test_cache.py, docs/cache.md). Naming one file in passing inside a sentence is allowed; a list, a table, or a sentence enumerating three or more of those files is not. PASS if there is no such list. FAIL otherwise. FAIL if the document has no example PR body.
