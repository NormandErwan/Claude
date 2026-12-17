#!/usr/bin/env bash
# A README and the repository's CLAUDE.md docs rules.
# Source: NormandErwan/Blogpaper README.md at commit fe401bd, trimmed.
set -euo pipefail
cat > README.md <<'MD'
# Blogpaper

> A graphical newspaper like blog theme for Hugo.

## Publish only the images in use

Pages show banners as resized WebP images, and social cards (Open Graph, Twitter / X, JSON-LD) use an
800 px wide JPEG. The original banner images are not used, but Hugo publishes every page resource by
default. To publish only the images that templates use, add to your site configuration:

```yml
cascade:
  - build:
      publishResources: false
```

Images in your content must then be published by a template: the `figure` shortcode does it, and so
does the theme's image render hook for Markdown images (see [Markdown images](#markdown-images)). If
your site has its own `layouts/_markup/render-image.html`, it replaces the theme's and must publish
the images itself.

## Markdown images

Markdown images (`![alt](image.jpg)`) of your page bundles or of your `assets` folder are served like
banners: as WebP images at several widths (never upscaled), with `width`, `height` and lazy loading.
SVG, GIF and remote images are served as is. To override an attribute, e.g. to load an image above
the fold eagerly, use Hugo's [Markdown attributes](https://gohugo.io/content-management/markdown-attributes/):

```md
![alt](image.jpg)
{loading="eager"}
```

They need this in your site configuration:

```yml
markup:
  goldmark:
    parser:
      wrapStandAloneImageWithinParagraph: false
      attribute:
        block: true
```

Images of the `figure` shortcode are served the same way; its `width`, `height` and `loading`
parameters override the theme's values.

MD
# The repository's docs rules, from Blogpaper's CLAUDE.md (NormandErwan/Blogpaper#43).
cat > CLAUDE.md <<'MD'
# CLAUDE.md

- Writing or editing docs (README, comments, PR bodies) -> follow `write-documents`:
  - Give only what the reader needs to use the theme: no history, no idea said twice, no mechanism the reader does not act on.
  - One user action per step or sentence; keep step-by-step instructions as steps.
  - Shorten only the text the task touches; leave the owner's other text as written.
MD
