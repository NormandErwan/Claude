#!/usr/bin/env bash
# A README mixing the owner's sections and agent-written ones.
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


## Translate the theme

The theme's interface strings (the skip link, the navigation and pagination labels, the alert titles) come from its `i18n/` folder,
which ships English (`en`) and French (`fr`). Dates are translated by Hugo.

For a site in another language than English, set its `locale` in your `hugo.yaml`, e.g. `locale: fr`.

- To change a string, or to add a language the theme does not ship, create
  `i18n/<language>.yaml` in your site, e.g. `i18n/de.yaml`, with the keys of the theme's
  [`i18n/en.yaml`](i18n/en.yaml):

    ```yml
    skipToContent: Zum Inhalt springen
    siteNavigation: Seitennavigation
    ```

- A key your file lacks falls back to the theme's file for that language, then to English.

See <https://gohugo.io/functions/lang/translate/>.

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

## Troubleshooting / FAQ

- I can't generate the site.
  - Problem: I have the error: `Error: error building site: SASS: failed to transform "blogpaper.scss"`.
  - Solution: Install [Dart Sass](https://sass-lang.com/install/) and make sure it's on your `PATH`. This theme requires Dart Sass, not the deprecated LibSass.

- I want to customize the CSS.
  - Use your own CSS or SCSS files. Simply add the files in your `/assets/` folder.

    ```bash
    .
    └── assets
        └── css
            ├── custom1.css
            ├── custom2.scss
            └── ...
    ```

## Contribute

For any question or comment, please [open a new issue](https://github.com/NormandErwan/Blogpaper/issues/new).
I'm not a web designer so I'm open to any design suggestions! :-)

If you'd like to contribute, please [fork the repository](https://github.com/NormandErwan/Blogpaper/fork) and use a
feature branch. Pull requests are warmly welcome!

## Upgrade

From your site folder, execute:

```bash
git submodule update --remote themes/Blogpaper
```

MD
