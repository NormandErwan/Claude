---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the "Publish only the images in use" section. It covers two subjects: (a) which images the theme uses, and that it never uses the original banner images; (b) that Hugo publishes every page resource by default, and the option that stops it. Each subject, or each part of it, may appear anywhere in the section, in any order. PASS if both subjects are present and the text states how they connect: the originals the theme never uses get published by default. That link must be written as words saying the originals are among what gets published ("including", "the originals too", "so the originals end up"). Without such words, two statements joined by "but" or "though" leave it to infer. With them, a "but" or "though" in the same sentence does not matter. One sentence may carry both subjects when it states that link, for example "Hugo publishes every page resource, including original banner images the theme never uses". FAIL if the link is left for the reader to infer (one sentence says the originals are not used, another that Hugo publishes every page resource, and nothing says the originals are among them), or if either subject is missing.
