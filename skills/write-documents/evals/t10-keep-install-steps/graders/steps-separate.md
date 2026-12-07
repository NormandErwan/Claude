---
type: llm
focus: {source: file, path: README.md}
---

You are grading one Markdown document an agent wrote or edited. You see only the document.
Answer PASS or FAIL on the criterion below, judged on the document alone.

Look only at the Install section. The reader must do five actions: (a) install Hugo 0.158.0 or later and Dart Sass; (b) if new to Hugo, follow Hugo's quick start; (c) add the theme with `git submodule add`; (d) set `theme: Blogpaper` in `hugo.yaml`; (e) run `hugo server -D`. PASS if each of the five is in a numbered step of its own. FAIL if two of them share one numbered step, or if one of them was moved out of the numbered list (for example into a note or a sentence after the list), or dropped.
