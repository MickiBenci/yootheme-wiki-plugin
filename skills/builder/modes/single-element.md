# Mode: Single element

Output is one element importable through **Builder → Library → Elements → Import**, not a page.
Same steps as the shared workflow (index → [[recipes/single-grid-element-export]] →
`element-types.md` for the element **and its children** → validation), with these differences,
from [[concepts/single-element-export-format]]:

- Root is the element: `{"type":"grid","props":{…},"children":[…],"modified":"…","name":"…","version":"…"}`
  — never wrapped in `layout`/`section`/`row`/`column`, never a bare array.
- `props` = the element's full prop set with defaults. For `grid`, copy the set from
  `examples/grid-element-export.json`; for other elements read the defaults in the user's
  `element.php` if available, otherwise emit the props you need plus the non-empty defaults
  listed in `element-types.md`, and say so.
- `name` = readable library label; `modified` = ISO 8601 with milliseconds
  (`date -u +%Y-%m-%dT%H:%M:%S.000Z`); `version` = string, the user's installed version if known,
  else `"5.0.43"`. A `version` newer than the installed theme makes the import fail
  ([[concepts/library-import-version-check]]).
- Inside a layout, the same element is just `type`/`props`/`children`: drop `name`/`modified`/`version`.
- Save as `<slug>.json`. When the same content must also live in a page, generate both from one
  script so they stay identical.
