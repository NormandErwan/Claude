---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the "Publish only the images in use" section. PASS if the reader learns all of: images in their content must then be published by a template; the `figure` shortcode and the theme's Markdown image hook do it; a site's own `layouts/_markup/render-image.html` must publish its images itself. FAIL if any is missing.
