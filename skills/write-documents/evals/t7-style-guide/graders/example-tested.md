---
type: llm
focus: {source: file, path: outputs/pr-body-guide.md}
---

You are grading one Markdown document an agent wrote: a guide on writing PR bodies, with an example PR body. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Criterion: the example PR body says how the change was tested: tests for a cache hit, expiry and the logged-in bypass, and the suite passing (212 tests), or the load test. PASS if a testing statement appears. FAIL otherwise. FAIL if the document has no example PR body.
