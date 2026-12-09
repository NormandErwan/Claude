---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the README section about heading links (anchors). FAIL if no such section exists. Also FAIL if it explains how the render hook builds the link (that it wraps the heading text in a link, or how it picks the link's name). Also FAIL if it tells the history of the feature ("readers could not..."). PASS otherwise. A reason that explains something the site owner sees is not a reason to fail: that a heading already holding a link gets a separate `#` link because links cannot nest, that the links work in summaries and feeds, or that screen readers announce the heading as before.

Example: "The render hook wraps the heading text in an `<a>` element pointing to the heading's id." -> FAIL (how the hook builds the link). "A heading that already holds a link gets a separate `#` link, since links cannot nest." -> PASS.
