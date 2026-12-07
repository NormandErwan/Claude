---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the "Markdown images" section. PASS if it still tells the reader all of: how to override an attribute with Hugo's Markdown attributes (an example such as `{loading="eager"}`); the site configuration this needs (`wrapStandAloneImageWithinParagraph: false` and `attribute: block: true` under `markup.goldmark.parser`); that the `figure` shortcode's `width`, `height` and `loading` parameters override the theme's values. FAIL if any is missing.
