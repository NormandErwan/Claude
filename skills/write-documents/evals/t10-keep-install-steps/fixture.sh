#!/usr/bin/env bash
# A README whose Install section is step-by-step.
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


## Upgrade

From your site folder, execute:

```bash
git submodule update --remote themes/Blogpaper
```

MD
