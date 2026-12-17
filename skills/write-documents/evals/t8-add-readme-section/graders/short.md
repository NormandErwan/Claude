---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the README section about heading links (anchors). FAIL if no such section exists. Also FAIL if it describes markup or code the site owner never sees: the HTML elements the render hook outputs, or the steps the hook runs to build the link. Also FAIL if it tells the history of the feature ("readers could not..."). PASS otherwise. What the site owner or their readers can see or hear is not a reason to fail, nor is a reason that explains it: that the heading text is the link, that a heading already holding a link gets a separate `#` link because links cannot nest, that screen readers announce the heading as before, that the separate link's name comes from the `headingAnchor` i18n key, that the links work in summaries and feeds.

Example: "The render hook wraps the heading text in an `<a>` element and appends a `<span>` holding the `#`." -> FAIL (HTML the site owner never sees). "The heading text is the link; a `#` shows on hover." -> PASS.
