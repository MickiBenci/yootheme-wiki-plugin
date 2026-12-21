---
title: footer multicolumn with newsletter
type: recipe
status: verified
yootheme_version: "5.0.53"
sources: ["[[sources/mcp-yootheme-connector]]"]
tags: [recipe, footer, newsletter, list, importable]
updated: 2026-12-17
---

# Footer Multicolumn with Newsletter

Footer with logo, newsletter, 4 columns of navigation links (with social icons), and a copyright line with a dynamic year. Based on the Circle demo (id `cc45121f`).

## Structure

```
layout
└─ section "Footer"       ← sticky: "reveal"
   ├─ row 1: image (logo) + text + newsletter
   ├─ row 2: 4 columns (layout: "1-4,1-4,1-4,1-4|1-2,1-2,1-2,1-2")
   │  ├─ headline h5 + list → list_item × n  (Company)
   │  ├─ headline h5 + list → list_item × n  (About)
   │  ├─ headline h5 + list → list_item × n  (Support)
   │  └─ headline h5 + list → list_item (icon: social)  (Follow Us)
   └─ row 3: text (copyright + dynamic year via JS)
```

## Key Props

| Element | Prop | Value | Notes |
|---|---|---|---|
| `section` | `sticky` | `"reveal"` | footer is revealed only when scrolling down |
| `section` | `width` | `"small"` | narrower content |
| `row` (nav) | `layout` | `"1-4,1-4,1-4,1-4\|1-2,1-2,1-2,1-2"` | 4 columns on md / 2 columns on mobile |
| `column` | `width_medium` | `"1-4"` | width from md up |
| `column` | `width_default` | `"1-2"` | mobile width (2 columns) |
| `newsletter` | `layout` | `"grid"` | field and button on one row |
| `newsletter` | `show_name` | `false` | hides the name field |
| `newsletter` | `button_icon` | `"mail"` | button icon |
| `list` | `link_style` | `"text"` | text links (no decoration) |
| `list_item` | `icon` | `"youtube"` etc. | UIkit icon for social links |
| `list_item` | `link_target` | `true` | open link in a new tab |

## Dynamic Year (JS)

```html
© <script>
  document.currentScript.insertAdjacentHTML(
    'afterend',
    '<time datetime="' + new Date().toJSON() + '">' +
    new Intl.DateTimeFormat(document.documentElement.lang, {year:'numeric'}).format() +
    '</time>'
  );
</script> Company Name. All rights reserved.
```

Paste as raw HTML into the `text.content` field.

## Importable JSON

```json
{
  "type": "layout",
  "version": "5.0.53",
  "children": [
    {
      "type": "section",
      "name": "Footer",
      "props": {
        "sticky": "reveal",
        "padding_top": "large",
        "padding_bottom": "large",
        "style": "default",
        "width": "small",
        "vertical_align": "",
        "image_position": "center-center",
        "image_size": "cover",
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
                  "type": "image",
                  "props": {
                    "image": "/path/to/logo.svg",
                    "image_width": "112",
                    "image_height": "30",
                    "image_svg_color": "emphasis",
                    "link": "#",
                    "text_align": "center",
                    "text_align_breakpoint": "s",
                    "text_align_fallback": "center",
                    "margin_top": "default",
                    "margin_bottom": "default"
                  }
                },
                {
                  "type": "text",
                  "props": {
                    "content": "Dolor sit amet consetetur sadipscing elitr, sed diam nonumy eirmod tempor.",
                    "text_align": "center",
                    "text_style": "large",
                    "maxwidth": "xlarge",
                    "block_align": "center",
                    "margin_top": "medium",
                    "margin_bottom": "medium",
                    "column_breakpoint": "m"
                  }
                },
                {
                  "type": "newsletter",
                  "props": {
                    "layout": "grid",
                    "gap": "small",
                    "button_style": "default",
                    "button_icon": "mail",
                    "button_mode": "button",
                    "label_button": "Subscribe",
                    "label_email": "Your E-Mail",
                    "label_first_name": "First name",
                    "label_last_name": "Last name",
                    "show_name": false,
                    "maxwidth": "xlarge",
                    "text_align": "center",
                    "block_align": "center",
                    "provider": {
                      "name": "mailchimp",
                      "after_submit": "message",
                      "message": "You've been subscribed successfully.",
                      "redirect": ""
                    },
                    "mailchimp": { "client_id": "", "list_id": "", "double_optin": true },
                    "cmonitor": { "client_id": "", "list_id": "" }
                  }
                }
              ]
            }
          ]
        },
        {
          "type": "row",
          "props": {
            "layout": "1-4,1-4,1-4,1-4|1-2,1-2,1-2,1-2",
            "margin_top": "xlarge",
            "margin_bottom": "xlarge"
          },
          "children": [
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m",
                "width_medium": "1-4",
                "width_default": "1-2"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Company",
                    "title_element": "h3",
                    "title_style": "h5",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "list",
                  "props": {
                    "list_type": "vertical",
                    "list_element": "ul",
                    "link_style": "text",
                    "show_link": true,
                    "show_image": true,
                    "image_align": "left",
                    "image_svg_color": "emphasis",
                    "image_vertical_align": true,
                    "list_horizontal_separator": ", ",
                    "margin_top": "medium",
                    "margin_bottom": "medium",
                    "column_breakpoint": "m"
                  },
                  "children": [
                    { "type": "list_item", "props": { "content": "Features", "link": "#" } },
                    { "type": "list_item", "props": { "content": "Pricing", "link": "#" } },
                    { "type": "list_item", "props": { "content": "Blog", "link": "#" } }
                  ]
                }
              ]
            },
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m",
                "width_medium": "1-4",
                "width_default": "1-2"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "About",
                    "title_element": "h3",
                    "title_style": "h5",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "list",
                  "props": {
                    "list_type": "vertical",
                    "list_element": "ul",
                    "link_style": "text",
                    "show_link": true,
                    "show_image": true,
                    "image_align": "left",
                    "image_svg_color": "emphasis",
                    "image_vertical_align": true,
                    "list_horizontal_separator": ", ",
                    "margin_top": "medium",
                    "margin_bottom": "medium",
                    "column_breakpoint": "m"
                  },
                  "children": [
                    { "type": "list_item", "props": { "content": "About Us", "link": "#" } },
                    { "type": "list_item", "props": { "content": "Our Team", "link": "#" } },
                    { "type": "list_item", "props": { "content": "Contact", "link": "mailto:info@example.com" } }
                  ]
                }
              ]
            },
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m",
                "width_medium": "1-4",
                "width_default": "1-2"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Support",
                    "title_element": "h3",
                    "title_style": "h5",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "list",
                  "props": {
                    "list_type": "vertical",
                    "list_element": "ul",
                    "link_style": "text",
                    "show_link": true,
                    "show_image": true,
                    "image_align": "left",
                    "image_svg_color": "emphasis",
                    "image_vertical_align": true,
                    "list_horizontal_separator": ", ",
                    "margin_top": "medium",
                    "margin_bottom": "medium",
                    "column_breakpoint": "m"
                  },
                  "children": [
                    { "type": "list_item", "props": { "content": "Documentation", "link": "#" } },
                    { "type": "list_item", "props": { "content": "FAQ", "link": "#" } },
                    { "type": "list_item", "props": { "content": "Cookie Settings", "link": "#consent-settings" } }
                  ]
                }
              ]
            },
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m",
                "width_medium": "1-4",
                "width_default": "1-2"
              },
              "children": [
                {
                  "type": "headline",
                  "props": {
                    "content": "Follow Us",
                    "title_element": "h3",
                    "title_style": "h5",
                    "image_align": "left",
                    "image_margin": "xsmall"
                  }
                },
                {
                  "type": "list",
                  "props": {
                    "list_type": "vertical",
                    "list_element": "ul",
                    "link_style": "text",
                    "show_link": true,
                    "show_image": true,
                    "image_align": "left",
                    "image_svg_color": "emphasis",
                    "image_vertical_align": true,
                    "list_horizontal_separator": ", ",
                    "margin_top": "medium",
                    "margin_bottom": "medium",
                    "column_breakpoint": "m"
                  },
                  "children": [
                    { "type": "list_item", "props": { "content": "YouTube", "icon": "youtube", "link": "https://www.youtube.com/@example", "link_target": true } },
                    { "type": "list_item", "props": { "content": "GitHub", "icon": "github", "link": "https://github.com/example", "link_target": true } },
                    { "type": "list_item", "props": { "content": "Twitter", "icon": "twitter", "link": "https://twitter.com/example", "link_target": true } }
                  ]
                }
              ]
            }
          ]
        },
        {
          "type": "row",
          "props": { "margin_top": "remove", "margin_bottom": "remove" },
          "children": [
            {
              "type": "column",
              "props": {
                "image_position": "center-center",
                "position_sticky_breakpoint": "m"
              },
              "children": [
                {
                  "type": "text",
                  "props": {
                    "content": "© <script> document.currentScript.insertAdjacentHTML('afterend', '<time datetime=\"' + new Date().toJSON() + '\">' + new Intl.DateTimeFormat(document.documentElement.lang, {year: 'numeric'}).format() + '</time>'); </script> Company Name. All rights reserved.",
                    "text_align": "center",
                    "text_style": "small",
                    "margin_top": "",
                    "margin_bottom": "",
                    "column_breakpoint": "m"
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
```

## Gotcha

- `section.sticky: "reveal"` reveals the footer only when scrolling down.
- Il layout `"1-4,1-4,1-4,1-4|1-2,1-2,1-2,1-2"` requires `width_medium: "1-4"` and `width_default: "1-2"` on every column, otherwise they stack at full width on mobile.
- `newsletter` requires the provider to be configured in the Builder (Mailchimp etc.); `client_id` and `list_id` must be filled in.
- `list_item.icon` accepts any UIkit icon name (`youtube`, `github`, `twitter`, `instagram`, `facebook`, `linkedin`).
