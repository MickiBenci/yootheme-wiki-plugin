---
title: contact page with map
type: recipe
status: verified
yootheme_version: "5.0.53"
sources: ["[[sources/mcp-yootheme-connector]]"]
tags: [recipe, map, description_list, contact, importable]
updated: 2026-12-17
---

# Contact Page with Map

Contact page with information columns built with `description_list` and a full-width Google map. Based on the Copper Hill demo (id `62674611`).

## Structure

```
layout
├─ section "Contact"
│  ├─ row (1 column)
│  │  └─ column (1-1)
│  │     ├─ headline
│  │     ├─ divider (style: "small")
│  │     ├─ text
│  │     └─ button → button_item (mailto:)
│  └─ row (3 columns, layout: "1-3,1-3,1-3")
│     ├─ column (1-3): headline + text + description_list
│     ├─ column (1-3): headline + description_list
│     └─ column (1-3): headline + text
└─ section "Map"
   └─ row
      └─ column (1-1)
         └─ map → map_item
```

## Key Props — description_list

| Prop | Value | Notes |
|---|---|---|
| `layout` | `"grid-2"` | label on the left, content on the right |
| `title_element` | `"div"` | label rendered as `<div>` (not a heading) |
| `title_grid_width` | `"small"` | label column width |
| `title_grid_column_gap` | `"small"` | horizontal gap between label and value |

## Key Props — map

| Prop | Value | Notes |
|---|---|---|
| `height` | `"600"` | map height in px (string) |
| `type` | `"roadmap"` | Google map type |
| `zoom` | `"16"` | initial zoom (string) |
| `zooming` | `false` | disables scroll zoom |
| `dragging` | `false` | disables dragging |
| `controls` | `false` | hides UI controls |
| `poi` | `false` | hides points of interest |
| `styler_saturation` | `"-100"` | grayscale |
| `styler_lightness` | `"90"` | lightens |
| `styler_gamma` | `"0.3"` | gamma contrast |
| `map_item.location` | `"lat,lng"` | coordinate string (e.g. `"50.71,-1.87"`) |

## Importable JSON

```json
{
  "type": "layout",
  "version": "5.0.53",
  "children": [
    {
      "type": "section",
      "name": "Contact",
      "props": {
        "padding_top": "large",
        "padding_bottom": "large",
        "style": "default",
        "width": "default",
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
                    "content": "We're here for you, and we look forward to your visit!",
                    "title_element": "h1",
                    "title_style": "h2",
                    "text_align": "left",
                    "maxwidth": "2xlarge",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "divider",
                  "props": {
                    "divider_element": "div",
                    "divider_style": "small"
                  }
                },
                {
                  "type": "text",
                  "props": {
                    "content": "Lorem ipsum dolor sit amet, consectetur adipisicing elit.",
                    "text_align": "left",
                    "maxwidth": "xlarge",
                    "margin_top": "medium",
                    "margin_bottom": "medium",
                    "column_breakpoint": "m"
                  }
                },
                {
                  "type": "button",
                  "props": {
                    "grid_column_gap": "small",
                    "grid_row_gap": "small",
                    "margin_top": "default",
                    "margin_bottom": "default"
                  },
                  "children": [
                    {
                      "type": "button_item",
                      "props": {
                        "content": "Write Us",
                        "button_style": "default",
                        "link": "mailto:info@example.com",
                        "icon_align": "left",
                        "dialog_layout": "modal",
                        "dialog_offcanvas_flip": true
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
          "props": {
            "layout": "1-3,1-3,1-3",
            "column_gap": "large",
            "row_gap": "large",
            "margin_top": "xlarge",
            "margin_bottom": "xlarge",
            "width": "default"
          },
          "children": [
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m",
                "width_medium": "1-3"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Get in Touch",
                    "title_element": "h2",
                    "title_style": "h4",
                    "title_decoration": "divider",
                    "margin_top": "medium",
                    "margin_bottom": "remove",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "text",
                  "props": {
                    "content": "123 Main Street, Anytown",
                    "text_align": "left",
                    "margin_top": "default",
                    "margin_bottom": "default",
                    "column_breakpoint": "m"
                  }
                },
                {
                  "type": "description_list",
                  "props": {
                    "layout": "grid-2",
                    "list_element": "ul",
                    "title_element": "div",
                    "title_grid_width": "small",
                    "title_grid_column_gap": "small",
                    "title_grid_row_gap": "small",
                    "show_title": true,
                    "show_content": true,
                    "show_link": true,
                    "show_meta": true,
                    "meta_align": "below-content",
                    "meta_style": "text-meta",
                    "column_breakpoint": "m"
                  },
                  "children": [
                    {
                      "type": "description_list_item",
                      "props": {
                        "title": "Phone",
                        "content": "<a class=\"uk-link-reset\" href=\"tel:+10005550001\">+1 (000) 555-0001</a>"
                      }
                    },
                    {
                      "type": "description_list_item",
                      "props": {
                        "title": "Email",
                        "content": "<a class=\"uk-link-reset\" href=\"mailto:info@example.com\">info@example.com</a>"
                      }
                    }
                  ]
                }
              ]
            },
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m",
                "width_medium": "1-3"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Opening Hours",
                    "title_element": "h2",
                    "title_style": "h4",
                    "title_decoration": "divider",
                    "margin_top": "medium",
                    "margin_bottom": "remove",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "description_list",
                  "props": {
                    "layout": "grid-2",
                    "list_element": "ul",
                    "title_element": "div",
                    "title_grid_width": "small",
                    "title_grid_column_gap": "small",
                    "title_grid_row_gap": "small",
                    "show_title": true,
                    "show_content": true,
                    "show_link": true,
                    "show_meta": true,
                    "meta_align": "below-content",
                    "meta_style": "text-meta",
                    "column_breakpoint": "m"
                  },
                  "children": [
                    {
                      "type": "description_list_item",
                      "props": {
                        "title": "Tue - Sat",
                        "content": "11 am - 11:30 pm"
                      }
                    },
                    {
                      "type": "description_list_item",
                      "props": {
                        "title": "Sun/Mon",
                        "content": "Closed"
                      }
                    }
                  ]
                }
              ]
            },
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m",
                "width_medium": "1-3"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Call for Reservations",
                    "title_element": "h2",
                    "title_style": "h4",
                    "title_decoration": "divider",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "text",
                  "props": {
                    "content": "<a class=\"uk-link-reset\" href=\"tel:+10005550001\">+1 (000) 555-0001</a><br>Bookings from 6pm - 9:30pm",
                    "margin_top": "remove",
                    "margin_bottom": "remove",
                    "column_breakpoint": "m"
                  }
                }
              ]
            }
          ]
        }
      ]
    },
    {
      "type": "section",
      "name": "Map",
      "props": {
        "padding_top": "none",
        "padding_bottom": "none",
        "style": "default",
        "width": "",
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
                  "type": "map",
                  "props": {
                    "height": "600",
                    "type": "roadmap",
                    "zoom": "16",
                    "max_zoom": 18,
                    "min_zoom": 0,
                    "zooming": false,
                    "dragging": false,
                    "controls": false,
                    "poi": false,
                    "styler_saturation": "-100",
                    "styler_lightness": "90",
                    "styler_gamma": "0.3",
                    "show_title": true,
                    "show_content": true,
                    "show_image": true,
                    "show_link": true,
                    "show_meta": true,
                    "title_element": "h3",
                    "title_hover_style": "reset",
                    "meta_element": "div",
                    "meta_align": "below-title",
                    "meta_style": "text-meta",
                    "link_style": "default",
                    "link_text": "Read more",
                    "image_svg_color": "emphasis",
                    "margin_top": "default",
                    "margin_bottom": "default"
                  },
                  "children": [
                    {
                      "type": "map_item",
                      "props": {
                        "title": "My Location",
                        "location": "40.7128,-74.0060",
                        "content": "<p>123 Main Street, Anytown</p><p><a href=\"mailto:info@example.com\">info@example.com</a></p>"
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

- `map_item.location` expects `"lat,lng"` as a string, not an object.
- I prop `styler_*` only work when the Google Maps API is configured on the site.
- `description_list` con `layout: "grid-2"` is the pattern for label/value pairs; prefer it to HTML tables for contact details and opening hours.
- `title_decoration: "divider"` on `headline` adds a decorative line under the heading (`uk-heading-divider`).
- To add a full-background hero before the Contact section: `section.height: "viewport"`, `section.height_viewport: 40`, `section.image: "..."`, `section.image_effect: "fixed"`.
