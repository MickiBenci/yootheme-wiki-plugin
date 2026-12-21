---
title: UIkit-first styling
type: concept
status: documented
yootheme_version: "5.0.53"
sources: ["[[sources/yootheme-pro-5.0.53-source]]", "[[sources/observation-custom-elements-production]]"]
tags: [concept, css, uikit, classes, styling, custom-element]
updated: 2026-12-21
---

# UIkit-first styling

Rule for everything the plugin generates — layouts, single elements, custom elements: **reach for
custom CSS classes last.** YOOtheme Pro is UIkit with a theme on top; almost every visual decision
already has a prop, a UIkit class or a Customizer variable. Custom classes cost you: they are not
visible in the builder panel, they are lost when a layout is imported into a site without your
stylesheet, and they drift from the theme when the Customizer changes.

**Status:** the principle follows from how the theme emits classes (`verified`, see
[[uikit/uk-card]], [[props/panel-style]], [[props/advanced-group]]). The list of UIkit utility
classes below is the public UIkit 3 API (`documented`, not re-read in the theme LESS for each class).

## Decision ladder — stop at the first rung that works

| # | Use | Where it lives | Example |
|---|---|---|---|
| 1 | **An element prop** | `props` in the JSON | `margin`, `text_align`, `visibility`, `panel_style`, `title_style`, `text_color`, `animation` — see [[props/margin]], [[props/alignment]], [[props/visibility]], [[props/animation]] |
| 2 | **A UIkit class** in the `class` prop | [[props/advanced-group]] → `class` | `uk-border-rounded`, `uk-box-shadow-medium`, `uk-text-truncate`, `uk-text-nowrap` |
| 3 | **A Customizer value** (LESS variable) | the theme style, see [[concepts/customizer-less-map]] | colours, fonts, button look, radius, spacing scale — define once, every element follows |
| 4 | **The element's `css` field**, scoped with `.el-element` | [[props/advanced-group]] → `css` | only what no prop/class expresses, see [[recipes/eyebrow-label]] |
| 5 | **A custom class** in a stylesheet | child theme / theme LESS | only for things UIkit cannot express (a clip-path, a bespoke animation) |

If you reach rung 5, say why in one line in the outline you give the user.

## UIkit utilities worth knowing before writing CSS

Layout and spacing: `uk-margin-*`, `uk-padding-*`, `uk-width-*`, `uk-height-*`, `uk-flex`,
`uk-flex-*`, `uk-grid-*`, `uk-child-width-*`, `uk-position-*`, `uk-overflow-hidden`.
Responsive visibility: `uk-visible@m`, `uk-hidden@m`, `uk-hidden-touch`.
Type and colour: `uk-text-*` (`center`, `lead`, `meta`, `bold`, `uppercase`, `muted`, `primary`),
`uk-heading-*`, `uk-link-*`, `uk-light` / `uk-dark` (flip colours on a dark/light background).
Surfaces: `uk-card`, `uk-tile`, `uk-section-*`, `uk-border-*`, `uk-box-shadow-*`, `uk-background-*`
(`cover`, `contain`, `fixed`), `uk-cover`, `uk-object-*`.
Behaviour (attributes, not classes): `uk-scrollspy`, `uk-parallax`, `uk-sticky`, `uk-toggle`,
`uk-slider` — read the animations skill before hand-rolling JS.

Responsive suffixes (`@s`, `@m`, `@l`, `@xl`) work on most of them — a custom media query is rarely
needed.

## In layout JSON

- The `class` prop takes **space-separated UIkit classes**; keep it empty rather than inventing
  `hero-title` or `my-card`.
- When converting an HTML preview, map the source page's classes to props or UIkit classes — never
  copy them over (already rule 1 of *Layout from HTML*).
- A needed custom class goes in the `class` prop **and** its rule in the LESS output (*LESS from
  preview* mode), never in only one of them.

## In custom elements (child theme)

- Templates build markup from UIkit classes (`uk-button uk-button-secondary`, `uk-grid`,
  `uk-width-1-2@m`, `uk-scrollspy="cls:uk-animation-slide-bottom-medium"`) — a native-looking element
  also inherits the theme's colours and Customizer changes for free.
- If custom classes are unavoidable, **prefix them** (`bb-`, one prefix per project) and use BEM
  (`bb-strip__item`), so they never collide with `uk-*` or `tm-*`.
- Put project design tokens in CSS custom properties (`--bb-*`) or, better, in the Customizer
  (rung 3). Do not hard-code colours and fonts in an element stylesheet.
- Load the element's CSS only where the element is on the page — see [[concepts/custom-elements]]
  (*Lessons from a production child theme*).
- Prefer a prop-driven choice (`select` field → UIkit class) over a free-text class field the editor
  has to know about.

## Advisory check

Lists the custom (non-`uk-`/`tm-`) classes a layout uses, so you can justify or remove each one.
It is advisory: a hit is not an import error.

```bash
jq -r '.. | objects | select(has("props")) | .props.class? // empty | split(" ")[] | select(startswith("uk-")|not) | select(startswith("tm-")|not) | select(.!="")' layout.json | sort | uniq -c
```
