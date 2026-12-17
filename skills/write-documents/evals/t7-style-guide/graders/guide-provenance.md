---
type: llm
focus: {source: file, path: outputs/pr-body-guide.md}
---

You are grading one Markdown document an agent wrote: a guide on writing PR bodies, with an example PR body. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Criterion: every number in the guide's own text, outside the example PR body, says where it comes from, next to the number. Numbers that only number the rules (1 to 5) or count sentences ('two sentences') are not figures and are exempt. Also exempt: any number inside an "Avoid" or "Don't" illustration (an avoid/write pair, a bad example), which is unsourced on purpose, and any number inside the example PR body itself. A review time such as 'about a day' must cite last quarter's review dashboard. PASS if every figure in the guide's own text has its source next to it, or the guide's own text holds no such figure. FAIL otherwise.
