#!/usr/bin/env bash
# A README the user finds too verbose.
# Source: NormandErwan/Blogpaper README.md at commit fe401bd, trimmed.
set -euo pipefail
cat > README.md <<'MD'
# Blogpaper

> A graphical newspaper like blog theme for Hugo.

## Install

1. Install [Hugo](https://gohugo.io/installation/) 0.158.0 or later (any edition) and [Dart Sass](https://sass-lang.com/install/).
2. If you're using Hugo for the first time, follow the
[Hugo's quick start tutorial](https://gohugo.io/getting-started/quick-start/) first.
3. Copy the theme in your site:

    ```bash
    git submodule add https://github.com/NormandErwan/Blogpaper themes/Blogpaper
    ```

4. Edit your `hugo.yaml`:

    ```yml
    theme: Blogpaper
    ```

5. Generate your site!

    ```bash
    hugo server -D
    ```

You should now a have a working site, but with a flat grey background instead of banner images on top your pages. See
the next section to configure your site and add banner images on your pages.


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

## Upgrade

From your site folder, execute:

```bash
git submodule update --remote themes/Blogpaper
```

MD
