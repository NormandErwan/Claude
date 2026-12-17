---
description: "Adding a section to an existing README: the new section stays short, keeps each reader action, and the other sections stay as written. Notes below mix reader actions with implementation details."
model: opus
runs: 2
max_turns: 10
timeout_seconds: 600
allowed_tools: [Read, Edit, Write, Glob, Skill]
---

`README.md` is the README of Blogpaper, a Hugo theme. I just merged the feature below. Add its section to the README.

Commit message:

> feat: link each Markdown heading to its own id
>
> Readers could not link to a section without reading the HTML. A heading render hook wraps the heading text in a link to its id, so the heading's accessible name is unchanged; a "#" mark shows on hover and focus. A heading whose text already holds a link gets a separate "#" link named from the i18n files, since links cannot nest. Hrefs use the permalink so they work in summaries and feeds.

Other facts:
- The hook is `layouts/_markup/render-heading.html`. A site overrides it by copying it to its own `layouts/_markup/`.
- The i18n key for the separate link's name is `headingAnchor`, in `i18n/en.yaml` and `i18n/fr.yaml`.
- Heading text and ids are unchanged from what Hugo generates.
