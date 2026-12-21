---
title: element presets catalogue (MCP)
type: source
status: verified
yootheme_version: "5.0.53"
sources: ["[[sources/mcp-yootheme-connector]]"]
tags: [source, mcp, presets]
updated: 2026-12-17
---

# Element Presets Catalogue

Official curated YOOtheme presets, obtained via `list_element_presets` of the MCP connector (standalone, no editor required). Each preset can be fetched with `get_element_preset(id)` → flat format → convert to nested for import (see [[concepts/flat-document-format]]).

---

## accordion (7 preset)

| ID | Name |
|---|---|
| `8cf55920` | Accordion One Item Start Closed |
| `0aada194` | Accordion Multiple Items Start Closed |
| `89e93753` | Accordion One Item Start Opened |
| `f3bbf023` | Accordion Multiple Items Start Opened |
| `c48bca89` | Accordion Image Left |
| `d2ac30ff` | Accordion Image Right |
| `bc3b2bad` | Accordion Image Top |

---

## grid (14 preset)

| ID | Name |
|---|---|
| `d41a9c9c` | Grid Panel Style Card |
| `b6ebd663` | Grid Gaps Column Small Row Large |
| `754e1ec3` | Grid Columns Auto |
| `20050fad` | Grid Divider |
| `e6a570a0` | Grid Gaps None |
| `421379c4` | Grid Center Columns |
| `4cb5c16c` | Grid Masonry |
| `96062193` | Grid Parallax |
| `a821ca51` | Grid Filter |
| `c793213c` | Grid Lightbox |
| `2ed03f3c` | Grid Panel Title Left Image Right |
| `70e4123e` | Grid Tile Checked |
| `eb3eb65d` | Grid Filter Pill |
| `b06a641c` | Grid Justify Columns |

---

## panel (16 preset)

| ID | Name |
|---|---|
| `dee86b67` | Panel Image Top |
| `f8298345` | Panel Image Between |
| `8f2d34a5` | Panel Style Card Default |
| `d68a2f4b` | Panel Style None |
| `deb7c580` | Panel Style Card Primary |
| `d2969f47` | Panel Style Card Hover |
| `fb6b629e` | Panel Style Card Secondary |
| `78079a7d` | Panel Link Title Image |
| `bee4a8bd` | Panel Link Panel |
| `f3d8867a` | Panel Link All |
| `7c7b172d` | Panel Title Left Meta Below |
| `44c0bf68` | Panel Title Left Meta Above |
| `1ee021f8` | Panel Image Left |
| `49212a98` | Panel Image Right |
| `4e1e790b` | Panel Content Force Left |
| `fac85b98` | Panel Content Columns Image Right |

---

## slideshow (21 preset)

| ID | Name |
|---|---|
| `b561420c` | Slideshow Content Center Thumbnav |
| `8e6fc0c7` | Slideshow Viewport Height Content Left |
| `5d8e81aa` | Slideshow Animation Pull |
| `5d1a3be2` | Slideshow Animation Push |
| `79afd0d0` | Slideshow Animation Slide |
| `7b57a07e` | Slideshow Animation Scale |
| `ad9800b3` | Slideshow Animation Fade Ken Burns |
| `56eacc92` | Slideshow Content Left Dotnav |
| `9cb25685` | Slideshow Images Dotnav Bottom Left |
| `1ece703a` | Slideshow Images Slidenav Bottom Right |
| `f5da9348` | Slideshow Thumbnav Center |
| `ca7c31b2` | Slideshow Images Thumbnav Below Left |
| `30db55d0` | Slideshow Images Thumbnav Below Right |
| `3e8d17ca` | Slideshow Overlay Default Center Center |
| `a2449931` | Slideshow Overlay Title Bottom Right |
| `a0f62419` | Slideshow Overlay Title Bottom Left |
| `0d56a505` | Slideshow Overlay Title Bottom |
| `5ccce426` | Slideshow Overlay Title Secondary Bottom Right |
| `8fc23feb` | Slideshow Content Left Parallax |
| `db869512` | Slideshow Video Autoplay |
| `2d6eacee` | Slideshow Viewport Height Content Center |

---

## How to use a preset

```python
# 1. Pick an ID from the tables above
# 2. Fetch the preset with the MCP tool
preset = mcp__yootheme__get_element_preset(id="a821ca51")  # Grid Filter

# 3. Convert flat → nested (see concepts/flat-document-format)
nested = flat_to_nested(preset)

# 4. Paste the nested result as an element in a layout
```

A preset is a **curated starting point**: change only the props your use case needs.

## Types not yet catalogued

`slider`, `gallery`, `list`, `quotation`, `countdown`, `table`. Update with `list_element_presets(type: "<tipo>")`.

## Riferimenti

- [[concepts/flat-document-format]] — flat→nested conversion
- [[sources/mcp-yootheme-connector]] — connector architecture
- [[issues/mcp-preset-validation]] — proposal to integrate it into the workflow
