---
title: pricing grid with monthly/yearly filter
type: recipe
status: verified
yootheme_version: "5.0.53"
sources: ["[[sources/mcp-yootheme-connector]]", "[[sources/demo-devstack]]"]
tags: [recipe, grid, pricing, filter, importable]
updated: 2026-12-17
---

# Pricing Grid with Monthly/Yearly Filter

Filterable pricing grid showing plan cards that toggle between Monthly and Yearly prices. Based on DevStack demo (id `ff3564cb`).

## Structure

```
layout
└─ section "Pricing"
   └─ row
      └─ column
         ├─ headline        ← page title
         ├─ text            ← subtitle / lead
         └─ grid            ← filter: true, filter_style: "subnav-pill"
            ├─ grid_item    ← tags: "Monthly", meta: "Free"
            ├─ grid_item    ← tags: "Monthly", meta: "Professional", panel_style: "card-primary"
            ├─ grid_item    ← tags: "Monthly", meta: "Enterprise"
            ├─ grid_item    ← tags: "Yearly", meta: "Free"
            ├─ grid_item    ← tags: "Yearly", meta: "Professional"
            └─ grid_item    ← tags: "Yearly", meta: "Enterprise"
```

## Key Props

| Element | Prop | Value | Notes |
|---|---|---|---|
| `grid` | `filter` | `true` | enables the filter |
| `grid` | `filter_style` | `"subnav-pill"` | pill-style tabs |
| `grid` | `filter_align` | `"center"` | centred tabs |
| `grid` | `filter_all` | `false` | hides the "All" tab |
| `grid` | `grid_default` | `"1"` | 1 column on mobile |
| `grid` | `grid_medium` | `"3"` | 3 columns from md up |
| `grid` | `panel_style` | `"card-default"` | base style for all cards |
| `grid` | `panel_padding` | `"large"` | card inner padding |
| `grid` | `show_meta` | `true` | shows meta (plan name) |
| `grid` | `meta_style` | `"h3"` | meta styled as h3 |
| `grid` | `show_title` | `true` | shows title (price HTML) |
| `grid` | `title_style` | `"h1"` | price styled as h1 |
| `grid` | `show_link` | `true` | shows the CTA button |
| `grid` | `link_style` | `"primary"` | CTA button style |
| `grid_item` | `tags` | `"Monthly"` or `"Yearly"` | filter tag (case-sensitive) |
| `grid_item` | `meta` | `"Free"` | plan name (above the price) |
| `grid_item` | `title` | HTML with price and period | e.g. `<p>$0</p><p class="uk-text-meta">Per user/month</p>` |
| `grid_item` | `content` | HTML `<ul>` | feature list |
| `grid_item` | `link` | `"#"` | CTA link |
| `grid_item` | `panel_style` | `"card-primary"` | only on the highlighted plan |

## Highlighted Plan

The "Professional" plan sets `panel_style: "card-primary"` directly on `grid_item`, which overrides the `panel_style` of the parent `grid`. This is the only built-in way to highlight one card in the grid without custom CSS.

## Feature List HTML Pattern

```html
<ul class="uk-list uk-list-large">
  <li>Feature Name</li>
  <li>Another Feature</li>
</ul>
```

For the highlighted plan (card-primary) add `uk-text-emphasis` to the `ul` for contrast.

## Importable JSON (3 plans, Monthly only)

```json
{
  "type": "layout",
  "version": "5.0.53",
  "children": [
    {
      "type": "section",
      "name": "Pricing",
      "props": {
        "padding_top": "large",
        "padding_bottom": "large",
        "style": "default",
        "width": "large",
        "vertical_align": "",
        "image_position": "center-center",
        "title_breakpoint": "xl",
        "title_position": "top-left",
        "title_rotation": "left"
      },
      "children": [
        {
          "type": "row",
          "children": [
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Pricing That Suits All Business Sizes",
                    "title_element": "h1",
                    "title_style": "heading-small",
                    "text_align": "center",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "text",
                  "props": {
                    "content": "Choose the plan that works best for you.",
                    "text_align": "center",
                    "text_style": "lead",
                    "maxwidth": "xlarge",
                    "block_align": "center",
                    "margin_top": "default",
                    "margin_bottom": "default",
                    "column_breakpoint": "m"
                  }
                },
                {
                  "type": "grid",
                  "props": {
                    "filter": true,
                    "filter_style": "subnav-pill",
                    "filter_align": "center",
                    "filter_all": false,
                    "filter_animation": "false",
                    "filter_grid_breakpoint": "m",
                    "filter_grid_width": "auto",
                    "filter_margin": "medium",
                    "filter_position": "top",
                    "filter_reverse": false,
                    "grid_default": "1",
                    "grid_medium": "3",
                    "panel_style": "card-default",
                    "panel_padding": "large",
                    "content_align": true,
                    "content_margin": "medium",
                    "content_margin_auto": true,
                    "content_column_breakpoint": "m",
                    "show_meta": true,
                    "meta_align": "above-title",
                    "meta_element": "div",
                    "meta_style": "h3",
                    "show_title": true,
                    "title_element": "div",
                    "title_style": "h1",
                    "title_hover_style": "reset",
                    "title_align": "top",
                    "title_grid_breakpoint": "m",
                    "title_grid_width": "1-2",
                    "show_content": true,
                    "show_link": true,
                    "link_style": "primary",
                    "link_size": "large",
                    "link_fullwidth": true,
                    "link_text": "Start Now",
                    "link_margin": "large",
                    "text_align": "center",
                    "image_align": "top",
                    "image_grid_breakpoint": "m",
                    "image_grid_width": "1-2",
                    "image_svg_color": "emphasis",
                    "show_image": true,
                    "show_hover_image": true,
                    "show_hover_video": true,
                    "show_video": true,
                    "lightbox_bg_close": true,
                    "panel_link": false,
                    "item_animation": false,
                    "item_maxwidth": "large",
                    "margin_top": "medium",
                    "margin_bottom": "medium",
                    "block_align": "center",
                    "position": "relative",
                    "position_z_index": "1"
                  },
                  "children": [
                    {
                      "type": "grid_item",
                      "props": {
                        "tags": "Monthly",
                        "meta": "Free",
                        "title": "<p class=\"uk-margin-remove\">$0</p><p class=\"uk-text-meta uk-margin-remove\">Per user / per month</p>",
                        "content": "<ul class=\"uk-list uk-list-large\"><li>Run 1 Job at a Time</li><li>Standard Build Machines</li><li>Up to 3 Users</li><li>Community Support</li></ul>",
                        "link": "#"
                      }
                    },
                    {
                      "type": "grid_item",
                      "props": {
                        "tags": "Monthly",
                        "meta": "Professional",
                        "title": "<p class=\"uk-margin-remove\">$59</p><p class=\"uk-text-meta uk-margin-remove\">Per user / per month</p>",
                        "content": "<ul class=\"uk-list uk-list-large uk-text-emphasis\"><li>Up to 100 Concurrent Job Runs</li><li>Standard Build Machines</li><li>Up to 10 Users</li><li>Web-based Support</li></ul>",
                        "link": "#",
                        "panel_style": "card-primary"
                      }
                    },
                    {
                      "type": "grid_item",
                      "props": {
                        "tags": "Monthly",
                        "meta": "Enterprise",
                        "title": "<p class=\"uk-margin-remove\">$99</p><p class=\"uk-text-meta uk-margin-remove\">Per user / per month</p>",
                        "content": "<ul class=\"uk-list uk-list-large\"><li>Custom Concurrency Limits</li><li>Elite Build Machines</li><li>Unlimited Users</li><li>24/7 Premium Support</li></ul>",
                        "link": "#",
                        "link_text": "Contact Sales"
                      }
                    }
                  ]
                }
              ]
            }
          ]
        }
      ]
    }
  ]
}
```

## Gotcha

- `grid_item.tags` must match the tab label exactly (case-sensitive).
- Con `filter_all: false` the first tag is shown by default, not "All".
- `panel_style` on `grid_item` overrides the parent `grid` `panel_style` for that card only.
- To add the Yearly tab: duplicate the 3 `grid_item` nodes with `tags: "Yearly"` and different prices.
- `content` is raw HTML: use UIkit classes for visual consistency.
