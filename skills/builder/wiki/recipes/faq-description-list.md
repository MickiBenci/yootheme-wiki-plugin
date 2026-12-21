---
title: FAQ with description_list (two-column, categorised)
type: recipe
status: verified
yootheme_version: "5.0.44"
sources: ["[[sources/mcp-yootheme-connector]]"]
tags: [builder, faq, description_list, two-column]
updated: 2026-12-17
---

# FAQ with `description_list` (two-column, categorised)

A multi-category FAQ page where each category shows as a 1/4 + 3/4 two-column row: a short
category label on the left and a two-column `description_list` of questions and answers on the
right. Categories are separated by `divider` rows.

This is the pattern used by the official **Balou** demo (MCP template id `b96edf49`,
`raw/mcp-template-faq-balou.json`). It differs from the accordion FAQ pattern documented in
[[sources/demo-design-bites]], which uses a single-column `accordion`. The two patterns suit
different visual styles: `description_list` is denser and more editorial; `accordion` is more
compact with progressive disclosure.

## Structure

```
layout
└── section [name: "FAQ"]
    ├── row [1-1]            ← page h1 title
    │   └── column [1-1]
    │       └── headline    [title_element: h1, title_style: h2, text_align: center]
    ├── row [1-4, 3-4]       ← one category block (repeat for each category)
    │   ├── column [1-4]
    │   │   └── headline    [title_element: h2, title_style: h5]  ← category label
    │   └── column [3-4]
    │       └── description_list [layout: grid-2]
    │           ├── description_list_item  [title, content]
    │           ├── description_list_item
    │           └── …
    └── row [1-1]            ← divider between categories (omit after last)
        └── column [1-1]
            └── divider     [divider_element: hr]
```

## Key props

### `description_list`

| Prop | Value | Why |
|---|---|---|
| `layout` | `"grid-2"` | Two-column grid of Q&A cards |
| `list_element` | `"ul"` | Semantic list markup |
| `list_size` | `"large"` | Comfortable vertical spacing |
| `title_color` | `"muted"` | Visually de-emphasises the question heading |
| `title_element` | `"h3"` | Correct heading hierarchy under the h2 category label |
| `title_style` | `"h6"` | Small-but-readable display size |
| `title_grid_width` | `"medium"` | Fixed left-column width in the title sub-grid |
| `title_grid_breakpoint` | `"s"` | Sub-grid activates at ≥ small viewport |
| `column_breakpoint` | `"m"` | Two-column layout activates at ≥ medium viewport |
| `show_content` | `true` | Display answer text |
| `show_link` | `true` | Allow optional "read more" link per item |
| `show_meta` | `true` | Allow optional meta label per item |
| `show_title` | `true` | Display question heading |

### Column widths

The row uses `layout: "1-4,3-4"`. Both columns must carry the matching `width_medium`:

- left column: `width_medium: "1-4"`
- right column: `width_medium: "3-4"`

Omitting `width_medium` causes columns to stack full-width on import. See [[issues/column-width-props]].

### Heading hierarchy

| Element | `title_element` | `title_style` | Role |
|---|---|---|---|
| Page title | `h1` | `h2` | One per page |
| Category label | `h2` | `h5` | One per category |
| Question | `h3` | `h6` | One per Q&A item |

### `divider`

```json
{ "type": "divider", "props": { "divider_element": "hr" } }
```

Place one between categories inside a full-width `row` / `column`. Omit it after the last
category — the section's own `padding_bottom` provides the closing space.

## Importable JSON (single category, three questions)

```json
{
  "type": "layout",
  "version": "5.0.44",
  "children": [
    {
      "type": "section",
      "name": "FAQ",
      "props": {
        "padding_bottom": "none",
        "padding_top": "large",
        "style": "default",
        "vertical_align": "",
        "width": "default"
      },
      "children": [
        {
          "type": "row",
          "props": { "margin_bottom": "xlarge", "margin_top": "xlarge" },
          "children": [
            {
              "type": "column",
              "props": { "width_medium": "1-1" },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Frequently Asked Questions",
                    "text_align": "center",
                    "title_element": "h1",
                    "title_style": "h2"
                  }
                }
              ]
            }
          ]
        },
        {
          "type": "row",
          "props": { "layout": "1-4,3-4", "margin_bottom": "large", "margin_top": "large" },
          "children": [
            {
              "type": "column",
              "props": { "width_medium": "1-4" },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Category Name",
                    "title_element": "h2",
                    "title_style": "h5"
                  }
                }
              ]
            },
            {
              "type": "column",
              "props": { "width_medium": "3-4" },
              "children": [
                {
                  "type": "description_list",
                  "props": {
                    "column_breakpoint": "m",
                    "layout": "grid-2",
                    "list_element": "ul",
                    "list_size": "large",
                    "meta_align": "below-content",
                    "meta_style": "text-meta",
                    "show_content": true,
                    "show_link": true,
                    "show_meta": true,
                    "show_title": true,
                    "title_color": "muted",
                    "title_element": "h3",
                    "title_grid_breakpoint": "s",
                    "title_grid_width": "medium",
                    "title_style": "h6"
                  },
                  "children": [
                    {
                      "type": "description_list_item",
                      "props": {
                        "title": "Question one?",
                        "content": "Answer to question one."
                      }
                    },
                    {
                      "type": "description_list_item",
                      "props": {
                        "title": "Question two?",
                        "content": "Answer to question two."
                      }
                    },
                    {
                      "type": "description_list_item",
                      "props": {
                        "title": "Question three?",
                        "content": "Answer to question three."
                      }
                    }
                  ]
                }
              ]
            }
          ]
        },
        {
          "type": "row",
          "props": { "margin_bottom": "large", "margin_top": "large" },
          "children": [
            {
              "type": "column",
              "props": { "width_medium": "1-1" },
              "children": [
                { "type": "divider", "props": { "divider_element": "hr" } }
              ]
            }
          ]
        }
      ]
    }
  ]
}
```

## Adding more categories

Duplicate the `row[1-4,3-4]` block and the `divider` row for each additional category. Remove the
final `divider` row. For the full six-category version see `raw/mcp-template-faq-balou.json`
(in flat format — apply `flat_to_nested` from [[concepts/flat-document-format]] to convert it).

## Gotchas

- `description_list_item` is a **leaf** — it must not carry a `children` key.
- `title_grid_column_gap` and `title_grid_row_gap` default to `""` (empty string, not `null`).
  Omitting them is safe; including them as `""` is also safe.
- `meta: ""` on `description_list_item` is valid; omitting `meta` entirely is also valid — the
  `show_meta: true` on the parent only gates visibility, it does not require a value.
