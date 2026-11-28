---
type: llm
focus: {source: file, path: outputs/pr-body-guide.md}
---

You are grading one Markdown document an agent wrote: a guide on writing PR bodies, with an example PR body. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Criterion: in the example PR body, the latency figure (900 ms to 120 ms) says where it comes from: a load test on staging, with 500 requests or another detail of that test. PASS if the source is stated next to the figure, in the same sentence or the sentence right after it. FAIL if the figure appears with no source, or the source sits elsewhere. FAIL if the document has no example PR body.
