# Mode: LESS from preview

Extract design tokens from the HTML/CSS preview — colours, font families, type scale, spacing,
border radii. Every request in this mode produces **both** outputs below, however it is phrased.

Read first:

1. [[concepts/customizer-less-map]] — the two style mechanisms (physical `theme.<slug>.less` files
   vs the Customizer's style-library JSON) and which output maps to which.
2. The `wiki/uikit/` pages for the components in the preview (e.g. the `color-mode` trap in
   [[uikit/uk-card]]) and [[sources/websites-demo]] for how official demos pair LESS with layouts.

## Output 1: LESS overrides

UIkit LESS variable overrides plus, when needed, `.tm-*` custom hooks. **Mark every variable you
could not verify** (in a wiki page or the user's theme source) **with a `// UNVERIFIED` comment**
and list them for the user.

## Output 2: style.json (Customizer import)

The importable JSON for the Customizer's style library, shaped exactly like the real export in
`examples/style-export-sample.json`:

```json
{
  "style": "{base style id}",
  "less": { "@variable-name": "value" },
  "modified": "{ISO 8601 timestamp with milliseconds}",
  "name": "{Readable name}"
}
```

**Step 0 — choose the base style.** `style` is **not** a project slug: it is the id of an existing
base style (`vendor/assets/uikit-themes/master-<id>/`) that the custom style layers on top of. In
the sample, `"style": "joline"` is an official style while `name` is the project's own label. Unless
the user names a style, pick one with the matcher:

1. From the preview, extract: background (White / Light / Dark / Black), primary colour family
   (warm / cool / neutral), visual type (Flat / Modern / Skeuomorphic).
2. If the theme source is available, read the header comment (`Name / Background / Color / Type`)
   of each `less/theme.*.less` and score: background match +3, type match +2, primary colour in the
   same family +1.
3. Quick reference when the source is not available:

   | Type | Background | Suggested base |
   |---|---|---|
   | Flat | White | `balou`, `craft`, `fjord` |
   | Flat | Dark / Black | `district`, `devstack`, `fuse` |
   | Modern | White | `morgan-consulting`, `makai` |
   | Skeuomorphic | Black | `circle` |
   | Minimal | White, neutral | `uikit` (plain base) |

4. Score ≥ 4 → use that style as the base. Below 4 → use `uikit`, the plain base. Tell the user
   which base you chose and why.

**`less` is delta-only.** Read the chosen base's `_import.less` for its defaults (when available)
and emit **only** variables whose value differs from the base — never repeat a default. The sample
overrides ~46 variables out of the hundreds its base defines.

**Variable validity.** Every `@variable` you emit must have been read this session — in the base
style's `_import.less`, the theme's `less/theme.less`, `vendor/assets/uikit/src/less/**`, or a
`wiki/uikit/` page — never produced by analogy. Variables absent from every Customizer panel group
are still legitimate: the Customizer's generic "custom variable" control accepts any `@` name.

**Google Fonts — `@internal-fonts`.** When a `*-font-family` override names a Google Font the base
style does not already load, also set `@internal-fonts` to the Google Fonts query string for every
custom family in use, joined with `|`, each with only the weights actually referenced —
**including the LESS tilde-escape**, exactly as the sample stores it:
`"~'Family:weight1,weight2|Family2:weight1'"` (the `~'...'` is part of the JSON string value).
Without it the font is named in CSS but never loaded.

- `less` is a **flat** map, `"@variable": "literal value"`.
- `modified` = ISO 8601 with milliseconds, like JS `Date.prototype.toISOString()`.
- The JSON is strict — no comments. Report uncertainty about individual variables in chat.
- Save as `style.<name-slug>.json` next to the layout JSON if one was generated.
