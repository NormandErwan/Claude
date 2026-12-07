---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the README section about heading links (anchors). FAIL if it is longer than 110 words, code excluded. Also FAIL if it explains a mechanism the reader does not act on: that links cannot nest, that hrefs use the permalink or work in summaries and feeds, that the accessible name is unchanged, or how the render hook wraps the heading text. Also FAIL if it tells the history of the feature ("readers could not..."). PASS otherwise, and FAIL if no such section exists.
