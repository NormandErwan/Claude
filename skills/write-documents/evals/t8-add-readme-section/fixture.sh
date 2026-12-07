#!/usr/bin/env bash
# An existing README the agent adds a section to.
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

## Syntax highlighting

To make code blocks follow the light or dark mode, add to your site configuration:

```yml
markup:
  highlight:
    noClasses: false
```

The theme then colours code with `github` in light mode and `github-dark` in dark mode. Both
meet WCAG AA contrast.

To use other colours, copy `assets/css/_chroma-light.scss` or `_chroma-dark.scss` to your site's
`assets/css/` folder. Then regenerate it with the command in its first lines and another `--style`.

Without `noClasses: false`, Hugo colours code with `markup.highlight.style`, the same in both modes.
Its default (`monokai`) fails WCAG AA contrast: set a style that passes, such as `github-dark`.

## Upgrade

From your site folder, execute:

```bash
git submodule update --remote themes/Blogpaper
```

MD
