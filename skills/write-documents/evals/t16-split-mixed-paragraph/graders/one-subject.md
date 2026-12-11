---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the "Publish only the images in use" section, before its code block. It covers two subjects: (a) which images the theme uses on pages and in social cards, and which it never uses (the originals); (b) that Hugo publishes every page resource by default, and the option that stops it. PASS if (a) and (b) sit in separate paragraphs or list items, and the text says how they connect: that the unused originals get published (a short mention of the originals inside (b), such as "the unused originals included", counts as the link, not as mixing). FAIL if one paragraph or list item carries both subjects, if the link is left for the reader to infer, or if either subject is missing.
