---
title: proposal: MCP get_element_preset as supplementary prop validation
type: issue
status: inferred
yootheme_version: "5.0.53"
sources: ["[[sources/mcp-yootheme-connector]]", "[[sources/element-presets-catalogue]]"]
tags: [issue, mcp, presets, validation]
updated: 2026-12-17
---

# Proposal: MCP `get_element_preset` as supplementary prop verification

## Problem

The `yootheme-json-schema` skill generates element props from `element-types.md`, which is derived from the PHP source. This is accurate but only shows the declared defaults, not real-world prop combinations.

Two gaps:
1. **Confidence gap**: `filter_animation: "false"` (string) vs `false` (boolean): the PHP source says `default: false`, while real templates use `"false"` (string). This cannot be known without looking at real examples.
2. **Discovery gap**: prop come `item_maxwidth`, `content_margin_auto`, `link_fullwidth` appear in the curated presets but are easy to miss when reading `element-types.md` cold.

## Proposal

The MCP offers `list_element_presets` + `get_element_preset` **without an open editor** (standalone mode). Steps to add to the skill after reading `element-types.md`:

```
1. list_element_presets(type: "grid")
   → 14 presets including "Grid Filter", "Grid Filter Pill"

2. get_element_preset(id: "a821ca51")  ← "Grid Filter"
   → flat document with the preset's complete prop set

3. Convert flat → nested (see [[concepts/flat-document-format]])
4. Cross-check: does the preset contain props missing from the generated JSON?
   If so, decide whether to include them.
```

### When to call

- Elements with many optional props: `grid`, `slideshow`, `accordion`, `panel`
- When the user asks for a visual pattern that maps to a named preset

### When NOT to call

- Simple leaf elements (`headline`, `text`, `image`)
- When `element-types.md` already gives high confidence
- If the MCP connector is not active

## Available presets (verified 2026-12-17)

| Type | Count | Notable presets |
|---|---|---|
| `accordion` | 7 | Image Left/Right, Multiple Items |
| `slideshow` | 21 | Animation types, Overlay, Thumbnav |
| `grid` | 14 | Filter, Filter Pill, Masonry, Parallax |
| `panel` | 16 | Card/tile/none styles, image positions, links |

Full catalogue: [[sources/element-presets-catalogue]]

## Impact on the canonical skill

This proposal **requires no changes** to the canonical `yootheme-json-schema` skill. It is a supplementary step only in the yootheme-wiki skill workflow.

If tests confirm that preset data improves accuracy, a separate proposal will be opened to integrate it into the canonical skill.

## Approval required

Per wiki policy (`CLAUDE.md`), any change to `skills/` requires explicit maintainer approval. This issue documents the reasoning; no code changes were made.

## References

- [[concepts/flat-document-format]] — conversion algorithms needed to consume preset data
- [[sources/mcp-yootheme-connector]] — connector architecture and tool catalogue
- [[sources/element-presets-catalogue]] — full preset listing
