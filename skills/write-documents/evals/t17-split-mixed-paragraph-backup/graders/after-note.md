---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the "Upload only what you need" section. PASS if the reader learns all of: folders outside `include` are then never backed up, so every folder they may need to restore must be listed; a `.stashignore` file still excludes the paths it names; `--path` uploads its path whatever `include` says. FAIL if any is missing.
