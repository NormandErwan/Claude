#!/usr/bin/env bash
# A README with several sections; the task names one to condense.
# Source: NormandErwan/Blogpaper README.md at commit fe401bd, trimmed.
set -euo pipefail
cat > README.md <<'MD'
# Blogpaper

> A graphical newspaper like blog theme for Hugo.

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

MD
