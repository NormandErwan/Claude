---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the README section about heading links (anchors). PASS if it tells the reader all three of: that each heading links to itself so they can copy a link to a section (a `#` shows on hover or focus); how to change the markup (copy `layouts/_markup/render-heading.html` to their site); that the separate link's name comes from the i18n key `headingAnchor`, so they can translate it. FAIL if any of the three is missing, or if no such section exists.
