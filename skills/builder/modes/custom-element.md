# Mode: Custom element

For sections native elements cannot express (GSAP/ScrollTrigger, custom widgets): build a builder
element in the child theme instead of an `html` element or a shortcode. Goal: the site editor
changes texts and images from the builder panel, never code. Read
`wiki/concepts/custom-elements.md` first — the verified loading rule
(`<child>/builder/<type>/element.php`, child theme only), `element.php` keys, `${builder.*}` prop
references, the template contract (always pass `$attrs`) and per-element scripts via `Metadata`.

- **The type key must be new**: `grid`/`grid_item` → `custom_grid`/`custom_grid_item` (the `title`
  is free). Never reuse a native key.
- **Fork** a native element when the section is "native + extra" (e.g. a GSAP grid = fork of `grid`
  + `grid_item` plus effect fields): copy it from the user's theme source
  (`packages/builder/elements/`), apply the rename checklist in the concept page, add only the new
  fields and markup.
- **From scratch** (start from `html/`) when native options are irrelevant: declare only the fields
  the editor needs.
- Layout JSON uses `{"type":"custom_grid", …}` like a native node; whitelist custom types when
  validating.
- Follow *Styling rules*: `uk-*` classes in templates, prefixed + BEM for the rest, a per-element
  stylesheet enqueued from the template, idempotent JS that survives builder re-renders (see
  *Lessons from a production child theme* in the concept page), and `php -l` after every PHP edit.
