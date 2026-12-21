# Changelog

All notable changes to this plugin are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses
[Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.3.0] — 2026-12-21

### Added
- `scripts/validate.sh` warns on custom (non-`uk-`/`tm-`) classes in the `class` prop, with a fixture
  and a test in `tests/run.sh`.
- Line-number index at the top of `json-schema/references/element-types.md`
  (`scripts/element-types-index.sh` regenerates it), so only the needed element is read.
- `builder` skill: check that the sibling skills exist before starting.

### Changed
- `builder` SKILL.md reduced from 300 to ~190 lines: the LESS, Single element and Custom element
  procedures moved to `skills/builder/modes/`, loaded only when the mode is used.
- Skill description now covers custom builder elements, GSAP sections and UIkit classes.
- *Common mistakes* and *Red flags* merged into one section.

## [1.2.0] — 2026-12-21

### Added
- Wiki: `concepts/uikit-first-styling` — rule and decision ladder to avoid custom CSS classes in
  favour of props, UIkit classes and Customizer values; `builder` skill gets a *Styling rules*
  section.
- Wiki: *Lessons from a production child theme* in `concepts/custom-elements` (parent/child pairs,
  per-element CSS, idempotent GSAP init in the builder preview, `content.php`, image helper) and
  source page `sources/observation-custom-elements-production`.
- README: custom elements and UIkit-first rules.

## [1.1.0] — 2026-12-21

### Added
- Wiki: `concepts/custom-elements` (custom builder elements in a child theme) and
  `concepts/flat-document-format` (nested vs flat serialisation, patch rules).
- Wiki recipes: `faq-description-list`, `pricing-grid-filter`, `contact-with-map`,
  `footer-multicolumn`, `team-grid`.
- Wiki sources: `mcp-yootheme-connector`, `element-presets-catalogue`; issue `mcp-preset-validation`.
- `builder` skill: new *Custom element* mode.
- `scripts/release.sh` and a release workflow: tagging a version now creates the GitHub Release
  with notes taken from this changelog.
- README section on how to receive updates.

### Fixed
- CI now runs on pushes to `master`.

## [1.0.0] — 2026-11-17

First public release as a Claude Code plugin.

### Added
- Plugin manifest and marketplace manifest (`/plugin marketplace add MickiBenci/yootheme-wiki-plugin`).
- `builder` skill: layouts from a brief or HTML, single Library elements, LESS + Customizer
  `style.json`, validate-only mode, observation capture to `~/.yootheme-wiki/observations/`.
- `scripts/validate.sh`: mechanical import checks for layouts, single elements and style files,
  tested against 80 real YOOtheme Pro exports with zero false positives.
- Validator regression fixtures (`tests/`), wiki lint (`scripts/lint-wiki.sh`) and CI.
- Optional `YOOTHEME_PRO_PATH` to read defaults and LESS variables from the user's own installation.

### Changed
- Everything translated to English, including the `json-schema` (v3.0.0) and `animations`
  (v2.0.0) skills, formerly `yootheme-json-schema` and `apply-animations`.
- `json-schema/references/field-types.md` rewritten: `image`, `link`, `video` and `location`
  serialise as plain strings and item lists as child nodes, matching every real export.
- Element reference and animation examples: leaf nodes no longer carry `"children": []`; examples
  use the `{"type":"layout", …}` root and set `width_*` on the columns of fractional rows.
- Wiki recipes converted from bare-array roots to importable `layout` objects.
- Theme-similarity matcher for choosing a Customizer base style is now built into the skill.

### Removed
- The raw source corpus (YOOtheme Pro source code, official demo exports, third-party articles,
  client layouts). It is copyrighted or private; the wiki keeps its own summaries and citations.
- Client names, copy, images and URLs from every example and page.
