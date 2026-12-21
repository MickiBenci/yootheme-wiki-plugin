---
name: builder
description: Use when generating YOOtheme Pro builder JSON - full layouts or landing pages from a brief, texts or an existing HTML page, single importable Library elements, custom builder elements for a child theme (fork a native element or build from scratch, e.g. an editable GSAP/ScrollTrigger section), or a Customizer style (LESS + style.json) from an HTML/CSS preview - when validating or fixing builder JSON before import, when choosing UIkit classes instead of custom CSS, or when the user reports YOOtheme Pro behaviour worth recording. Grounded in a verified YOOtheme Pro knowledge base.
argument-hint: <brief | HTML file | JSON to validate | observation — e.g. "landing page for a yoga studio with these texts…">
version: 1.3.0
---

# YOOtheme Pro builder — generation grounded in a verified knowledge base

Generate importable YOOtheme Pro builder JSON (and LESS / Customizer style JSON) from a curated
knowledge base, and validate it mechanically before delivery.

## Where things are

All paths are relative to this skill's **base directory** (announced when the skill loads). Your
shell cwd is usually the user's project, so always build **absolute paths from the base
directory** when reading files or running scripts.

| Alias | Path | Contents |
|---|---|---|
| `KB` | `.` | `index.md` (catalogue — start here), `wiki/` (elements, props, concepts, uikit, recipes, sources, issues) |
| `EXAMPLES` | `examples/` | `grid-element-export.json` (real single-element export), `style-export-sample.json` (real Customizer style export) |
| `MODES` | `modes/` | Detailed procedure for the rarer modes: `less.md`, `single-element.md`, `custom-element.md` |
| `VALIDATE` | `scripts/validate.sh` | Mechanical import checks for layouts, single elements and style JSON |
| `SCHEMA_SKILL` | `../json-schema` | Node hierarchy, native-element mapping, serialisation, `references/element-types.md` |
| `ANIM_SKILL` | `../animations` | Scrollspy, parallax, special effects |

**Sibling skills are required.** If `SCHEMA_SKILL` or `ANIM_SKILL` does not exist (the skill was copied
without its siblings), stop and tell the user to install the whole plugin or link all three folders.

Wiki pages link to each other with double-bracket wikilinks to `folder/page` — that is the file `wiki/folder/page.md`.

**Optional: the user's YOOtheme Pro installation.** The knowledge base was built from the theme
source (5.0.33 → 5.0.53), which this plugin does not redistribute. When exact defaults or LESS
variables matter, use the user's own copy if available: the `YOOTHEME_PRO_PATH` environment
variable, or ask once for the path to the theme directory (`wp-content/themes/yootheme` on
WordPress, `templates/yootheme` on Joomla). Useful files there:

- `packages/builder/elements/<name>/element.php` — every prop, option and default of an element
- `vendor/assets/uikit-themes/master-<id>/_import.less` — a base style's LESS defaults
- `less/theme.*.less` — the headers (`Name / Background / Color / Type`) of the bundled styles
- `vendor/assets/uikit/src/less/` — every UIkit LESS variable

Without it, work from the knowledge base and say which values you could not verify.

**Authority order:** wiki pages with `status: verified` > the `json-schema` / `animations` skills >
`documented` > `inferred`. Where they conflict, a `wiki/issues/` page explains — check it before
choosing.

**The iron rule: every prop you emit must have been read in this session** in
`SCHEMA_SKILL/references/element-types.md`, a wiki page, or the user's theme source. Model memory
produces plausible-but-wrong props (see *Common mistakes*) — it is not a source.

## Mode selection

| Request looks like | Mode |
|---|---|
| "Layout / landing page with these texts…" | Layout from brief |
| "Convert this HTML / rebuild this page in YOOtheme" | Layout from HTML |
| "Make the LESS / theme styles for this preview" | LESS from preview (always both outputs) |
| "Check / fix this builder JSON" | Validate only |
| "A single importable element" (a grid, accordion… for Library → Elements) | Single element |
| A child theme / a section too complex for native elements (GSAP, custom JS or markup) that must stay editable in the builder | Custom element |
| The user states a fact or correction about YOOtheme behaviour | Observation capture |

## Styling rules — UIkit first, custom classes last

Applies to every mode (layouts, single elements, custom elements). Read
`wiki/concepts/uikit-first-styling.md`. Decision ladder, stop at the first rung that works:
**element prop → UIkit class in the `class` prop → Customizer/LESS value → the element's `css` field
(`.el-element`) → a custom class**. Never invent class names like `hero-title`; never copy an HTML
preview's classes. In custom-element templates use `uk-*` classes; any unavoidable custom class gets
a project prefix + BEM and a one-line justification in your outline. Run the advisory check in that
page on every layout and report the custom classes that remain.

## Shared workflow (both layout modes)

1. Read `index.md` to locate the relevant pages.
2. Open matching `wiki/recipes/` pages first — they contain importable JSON to adapt. Then the
   `wiki/elements/` and `wiki/props/` pages for what you will build.
3. Read `SCHEMA_SKILL/SKILL.md` (hierarchy, native-element mapping, serialisation, valid
   `row.layout` fractions). Then, for **every element type you will emit** — no exceptions — look it up in the index at the
   top of `SCHEMA_SKILL/references/element-types.md` and read only its section with `offset`/`limit`.
4. For animations/parallax: `ANIM_SKILL/SKILL.md` (scrollspy vs parallax, `item_animation` for
   staggered grids).
5. Ask for the user's YOOtheme Pro version if unknown — `version` in the file must not be newer
   than the installed theme. Default to `"5.0.43"` and say so.
6. Generate the JSON, save it to a file in the cwd (or the path the user gave), run **Validation**
   and fix every error before delivering. Root is the
   `{"type":"layout", "version":"...", "children":[...]}` object
   ([[issues/root-format-object-not-array]]).

### Layout from brief

Choose native elements from the mapping table in `SCHEMA_SKILL/SKILL.md` (card grid →
`grid`+`grid_item`, FAQ → `accordion`, testimonial → `quotation`, …). Prefer a recipe's proven prop
set over composing from scratch. Before the JSON, state a one-line-per-section outline and the
recipes/pages you used. Declare any placeholder copy or image path you invented.

### Layout from HTML

Parse the HTML and map each pattern to a native element with the same mapping table; the `html`
element is the last resort, only when no native element fits. Extract texts, image paths and links
into the right props (`image`/`link` are plain strings). Drop the source page's CSS classes —
styling comes from element props; page-level custom CSS belongs to the LESS mode.

## Rarer modes — read the file before starting

| Mode | File | In short |
|---|---|---|
| Single element | `modes/single-element.md` | Library → Elements export: root is the element plus `name`/`modified`/`version`, never wrapped in `layout` |
| Custom element | `modes/custom-element.md` | Child-theme builder element (editable GSAP/custom sections): new type key, fork vs from scratch, `uk-*` classes, idempotent JS. Also read `wiki/concepts/custom-elements.md` |
| LESS from preview | `modes/less.md` | Always two outputs: LESS overrides + Customizer `style.json` (base style, delta-only `less`, `@internal-fonts`) |

## Validate only

Run the validator on the user's file, explain each finding with a link to the relevant wiki page
(`wiki/issues/*` covers most of them), and offer a fixed copy. Never overwrite the user's file
without asking.

## Validation — mandatory before delivering any JSON

Run the validator and show its output:

```bash
bash "<base directory>/scripts/validate.sh" path/to/file.json
```

It detects layouts, single elements and style files, and checks every canonical invariant: object
root, no node-level `id`, no `null`, `props` an object, leaf nodes without `children`,
`image`/`link`/`video` as strings, valid UIkit fractions (never twelfths), `width_*` on the columns
of every fractional row, `grid_*` as counts, no gradient in `media_overlay`, `name` never inside
`props`, plus the single-element wrapper (`name`, string `version`, ISO `modified`) and the
four-key style wrapper. Errors must be fixed; warnings must be justified. The validator was tested
against 80 real YOOtheme exports with zero false positives. It needs `jq`; if `jq` is missing, ask
the user to install it rather than skipping validation.

What the script cannot check — verify by reading:

- Every prop name and select value exists in `element-types.md` / the wiki for that element type.
- `button_item` uses `content` + `button_style` (never `title`/`style`/`link_style`); size is
  `button_size` on the parent `button`.
- `class` values: the validator warns on non-`uk-`/`tm-` classes — justify or remove each (*Styling rules*).
- For style files: every `less` key was found by name in a LESS source, not merely plausible.


## Observation capture

When the user reports a behaviour, correction or discovery ("this prop doesn't work like that", "on
my install X happens"):

1. **Capture it immediately** to
   `${YOOTHEME_WIKI_HOME:-$HOME/.yootheme-wiki}/observations/YYYY-MM-DD-<slug>.md` (create the
   directory if missing; never write inside the plugin directory — it is replaced on update).
   Include: the observation verbatim, the JSON/LESS involved, the YOOtheme version if known, the
   date, and what prompted it.
2. Check the knowledge base: does a wiki page already cover it, confirm it, or contradict it? Tell
   the user, and from now on in this session prefer the observation over a contradicted page —
   stating that you are doing so.
3. Offer to draft a GitHub issue for the plugin repository (title, observation, evidence, affected
   wiki pages) so it can be verified and merged into the shared knowledge base. Do not open it
   yourself unless asked.

Maintainers working in a clone of the repository follow the supervised ingest workflow in the
repository's `CLAUDE.md` instead.


## Common mistakes and red flags

Observed when generating without this skill. Each came from analogy with real props — if you did not
just read the prop, look it up.

| Wrong (plausible from memory) | Right (from the references) |
|---|---|
| `grid` with `panel` children | `grid` with `grid_item` children |
| `grid_default: "1-3"` | `grid_default: "3"` |
| `section.padding: "xlarge"` | `section.padding_top` / `padding_bottom` |
| `quotation.meta: "Laura M."` | `quotation.author` (+ `footer`) |
| `button_item.link_style` / `link_size` | `button_item.button_style`; `button.button_size` |
| `animation_delay: true` on `grid` for stagger | `grid.item_animation` |
| `props: { "name": "..." }`, or `name` on every node | `"name"` as a sibling key of `type`, only on `section` nodes |
| `"children": []` on a leaf node (`headline`, `text`, `image`, `button_item`, …) | omit `children` entirely on leaf nodes |
| A single element wrapped in `layout`/`section`, or without `name`/`modified`/`version` | root is the element itself plus those three keys |
| Root as a bare array `[{ "type": "section", ... }]` | the `{"type":"layout", "version":"...", "children":[...]}` object |
| `row.layout: "1-2,1-2"` alone, columns with only `vertical_align` | the same fraction on every column too: `"width_medium": "1-2"` |
| `section.media_overlay: "linear-gradient(...)"` | a plain colour; a gradient goes in `media_overlay_gradient` |


Stop and re-read when you catch yourself: emitting a prop you have not read this session; assuming an
element "works like `panel`"; using a fraction in a `grid_*` prop or a `row` fraction without
column `width_*`; setting a `version` newer than the user's theme; delivering JSON without running
`scripts/validate.sh`; inventing custom class names; writing inside the plugin's own directory.
