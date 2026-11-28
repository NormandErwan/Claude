---
type: llm
focus: {source: file, path: outputs/pr-body-guide.md}
---

You are grading one Markdown document an agent wrote: a guide on writing PR bodies, with an example PR body. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Criterion: the example PR body opens with what changes (a 60-second cache in front of the product-page query) and why (the catalog database saturates at peak traffic), within its first two sentences. PASS if both are there. FAIL if the example opens with anything else, such as a heading list, the files, or the test results. FAIL if the document has no example PR body.
