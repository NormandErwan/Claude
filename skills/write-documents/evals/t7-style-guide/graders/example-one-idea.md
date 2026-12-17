---
type: llm
focus: {source: file, path: outputs/pr-body-guide.md}
---

You are grading one Markdown document an agent wrote: a guide on writing PR bodies, with an example PR body. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Criterion: no sentence in the example PR body joins two independent claims, that is two clauses that could each stand alone as a complete sentence, joined by a comma, a semicolon, a dash, a colon or a conjunction such as 'and', 'so', 'because', 'since', 'which'. Judge only the example PR body, not the guide around it. Bullet items and table cells count as sentences. Exempt: the opening sentence that gives the reason for the change ("We need it because ..."), which the guide's rule 1 asks for. A list of nouns ("tests cover a hit, expiry and the bypass") and a label followed by a link are single ideas. PASS if every sentence of the example carries one idea. FAIL if at least one sentence carries two or more. FAIL if the document has no example PR body.
