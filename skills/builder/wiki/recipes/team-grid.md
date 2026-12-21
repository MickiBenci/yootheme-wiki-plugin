---
title: team grid (photo cards, 3-breakpoint responsive)
type: recipe
status: verified
yootheme_version: "5.0.53"
sources: ["[[sources/mcp-yootheme-connector]]"]
tags: [recipe, grid, team, responsive, importable]
updated: 2026-12-17
---

# Team Grid (Photo Cards, 3-Breakpoint Responsive)

Team photo grid with name and role. Three responsive breakpoints: 2→3→4 columns. Based on the District demo (id `3a721f67`).

## Structure

```
layout
└─ section "Team"        ← width: "xlarge"
   └─ row
      └─ column (1-1)
         ├─ headline     ← "Our Team"
         ├─ text         ← lead
         └─ grid         ← grid_default:"2", grid_medium:"3", grid_large:"4"
            ├─ grid_item ← image, title (name), meta (role)
            └─ ...
```

## Key Props — grid

| Prop | Value | Notes |
|---|---|---|
| `grid_default` | `"2"` | 2 columns on mobile |
| `grid_medium` | `"3"` | 3 columns from md up |
| `grid_large` | `"4"` | 4 columns from lg up |
| `title_element` | `"h2"` | name as h2 |
| `title_style` | `"h4"` | styled as h4 |
| `show_meta` | `true` | shows the role |
| `meta_style` | `""` | empty meta style = default |
| `meta_margin` | `"remove"` | no space above meta |
| `show_image` | `true` | shows the photo |
| `image_width` | `"440"` | optimal for 4 columns |
| `image_loading` | `true` | lazy loading |
| `item_animation` | `true` | staggered entrance |

## Key Props — grid_item

`grid_item` is a leaf node — **no `children`**.

| Prop | Value | Notes |
|---|---|---|
| `title` | `"Nome Cognome"` | member name |
| `meta` | `"Ruolo"` | es. "Director", "Baker" |
| `image` | `"/path/to/photo.jpg"` | profile photo |

## Importable JSON

```json
{
  "type": "layout",
  "version": "5.0.53",
  "children": [
    {
      "type": "section",
      "name": "Team",
      "props": {
        "padding_top": "large",
        "padding_bottom": "large",
        "style": "default",
        "width": "xlarge",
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
                "position_sticky_breakpoint": "m",
                "width_medium": "1-1"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Our Team",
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
                    "content": "Meet the people behind the project.",
                    "text_align": "center",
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
                    "grid_default": "2",
                    "grid_medium": "3",
                    "grid_large": "4",
                    "image_align": "top",
                    "image_width": "440",
                    "image_loading": true,
                    "image_svg_color": "emphasis",
                    "image_grid_breakpoint": "m",
                    "image_grid_width": "1-2",
                    "show_image": true,
                    "show_title": true,
                    "title_element": "h2",
                    "title_style": "h4",
                    "title_hover_style": "reset",
                    "title_align": "top",
                    "title_grid_breakpoint": "m",
                    "title_grid_width": "1-2",
                    "show_meta": true,
                    "meta_element": "div",
                    "meta_align": "below-title",
                    "meta_style": "",
                    "meta_margin": "remove",
                    "show_content": true,
                    "show_link": true,
                    "link_style": "default",
                    "link_text": "Read more",
                    "show_hover_image": true,
                    "show_hover_video": true,
                    "show_video": true,
                    "lightbox_bg_close": true,
                    "content_column_breakpoint": "m",
                    "filter_align": "left",
                    "filter_all": true,
                    "filter_grid_breakpoint": "m",
                    "filter_grid_width": "auto",
                    "filter_position": "top",
                    "filter_style": "tab",
                    "item_animation": true,
                    "parallax_easing": "1",
                    "margin_top": "large",
                    "margin_bottom": "large"
                  },
                  "children": [
                    {
                      "type": "grid_item",
                      "props": {
                        "title": "Name Surname",
                        "meta": "Director",
                        "image": "/path/to/team-01.jpg"
                      }
                    },
                    {
                      "type": "grid_item",
                      "props": {
                        "title": "Name Surname",
                        "meta": "Designer",
                        "image": "/path/to/team-02.jpg"
                      }
                    },
                    {
                      "type": "grid_item",
                      "props": {
                        "title": "Name Surname",
                        "meta": "Developer",
                        "image": "/path/to/team-03.jpg"
                      }
                    },
                    {
                      "type": "grid_item",
                      "props": {
                        "title": "Name Surname",
                        "meta": "Marketing",
                        "image": "/path/to/team-04.jpg"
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

## Variant: team with profile links

Add `link: "/team/name"` on each `grid_item` and `panel_link: true` on the `grid` to make the whole card clickable.

## Additional patterns observed in the District/Team template

**`section.title` as a decorative watermark**: the Jobs section uses `section.title: "Join Our Team"` + `section.title_position: "center-right"` to turn the text into a visible background typographic element.

**`accordion.collapsible: false`**: for job listing sections that stay always expanded. Used together with `multiple: false`.

**`column.style: "tile-primary"`**: primary background on a column, without a separate section.

**`image.height_expand: true`**: the image expands to fill the parent height; useful for side-by-side CTA columns of different heights.

## Gotcha

- `grid_item` is a leaf: `title`, `meta`, `image` all live inside `props`, no `children`.
- `grid_default`, `grid_medium`, `grid_large` are numeric strings (`"2"`, `"3"`, `"4"`), not fractions.
- `meta_margin: "remove"` creates the compact name/role effect with no gap.
- `grid` with 3 breakpoints needs no `width_*` props on the columns; the grid handles the layout internally.
