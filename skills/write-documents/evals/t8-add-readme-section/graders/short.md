---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the README section about heading links (anchors). FAIL if no such section exists. Also FAIL if it gives an internal reason the site owner cannot observe: that links cannot nest, or how the render hook wraps the heading text in a link. Also FAIL if it tells the history of the feature ("readers could not..."). PASS otherwise. Behaviour the site owner can observe is not a reason to fail: that the links work in summaries and feeds, or that screen readers announce the heading as before.

Example: "A heading that already holds a link gets a separate `#` link, since links cannot nest." -> FAIL ("since links cannot nest" is an internal reason). The same sentence without "since links cannot nest" -> PASS.
