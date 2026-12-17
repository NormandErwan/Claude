#!/usr/bin/env bash
# A README whose Alerts section the task condenses.
# Source: NormandErwan/Blogpaper README.md at commit fe401bd, trimmed.
set -euo pipefail
cat > README.md <<'MD'
# Blogpaper

> A graphical newspaper like blog theme for Hugo.

## Customise banner height

Banner heights are controlled by CSS custom properties. Override them with a custom CSS file in
your `/assets/css/` folder (see the CSS customisation entry in Troubleshooting / FAQ):

| Variable | Default | Description |
|---|---|---|
| `--summary__banner-min-height` | `10rem` | Minimum height of banners on list/homepage cards |
| `--summary__banner-max-height` | `30rem` | Maximum height of banners on list/homepage cards |
| `--header--main-min-height` | `0rem` | Minimum height of the full-page header banner |

Example — taller summary cards with a minimum hero height:

```css
:root {
  --summary__banner-min-height: 20rem;
  --summary__banner-max-height: 40rem;
  --header--main-min-height: 50rem;
}
```

## Alerts

GitHub-style alerts render as callouts, with a colour per type in light and dark mode:

```md
> [!NOTE]
> Useful information that users should know, even when skimming content.
```

The five GitHub types are styled: `NOTE`, `TIP`, `IMPORTANT`, `WARNING` and `CAUTION`. Their titles
come from the theme's i18n files (`alertNote`, `alertTip`...); text after the type replaces the title
(`> [!TIP] My own title`). Other types render with the text colour. Change a colour with the
`--alert--<type>-color` CSS custom properties (see [Customise banner height](#customise-banner-height)
for how to override them).

## Heading anchors

Each Markdown heading links to its own `id`, so readers can copy a link to a section: a `#` mark shows
next to the heading on hover and on keyboard focus. Heading text and ids stay as Hugo generates them.
A heading whose text already holds a link gets a separate `#` link instead, named for screen readers
from the theme's i18n files (`headingAnchor`). To change the markup, copy
`layouts/_markup/render-heading.html` to your site's `layouts/_markup/`.

MD
