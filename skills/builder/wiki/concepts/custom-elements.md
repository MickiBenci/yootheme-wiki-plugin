---
title: custom builder elements in a child theme
type: concept
status: verified
yootheme_version: "5.0.53"
sources: ["[[sources/yootheme-pro-5.0.53-source]]", "raw/observations/2026-11-18-custom-element-type-key.md", "[[sources/observation-custom-elements-production]]"]
tags: [concept, builder, child-theme, custom-element, php, gsap]
updated: 2026-12-21
---

# Custom builder elements in a child theme

A child theme can add its own element types to the Page Builder by dropping folders into
`<child-theme>/builder/`. They show up in the element picker next to the native ones, with their own
fields, and render through a PHP template. This is the right tool when a section is too complex for
native elements (GSAP/ScrollTrigger timelines, custom markup, JS widgets) and you don't want it locked
in an `html` element or a shortcode: the editor still edits texts and images from the builder panel.

**Status:** the loading mechanism and the element file format are `verified` by reading the 5.0.53
source. The GSAP pattern at the end is `inferred` (built from the same API, not yet tested on a real
install).

## How YOOtheme finds them (WordPress)

`raw/yootheme_wp_5.0.53/packages/builder-wordpress/bootstrap.php:60-65`:

```php
if ($childDir = $app->config->get('theme.childDir')) {
    $files = File::glob("{$childDir}/builder/*/element.{json,php}");
    // element.php is skipped if an element.json sits in the same folder
    $builder->addTypePath(array_filter($files, $filter));
}
```

- `theme.childDir` is set by `theme-wordpress/src/ThemeLoader.php:40-53` only when a child theme is
  active (`is_child_theme()`); the same code also loads `<child>/config.php`.
- One level only: `builder/<name>/element.php` (or `element.json`). Nested folders are not scanned.
- **`element.json` wins over `element.php`** in the same folder. Native elements in 5.x ship as
  `element.php` (a PHP file returning an array), which allows closures in `transforms`: prefer `.php`.
- **The type key must be new** (user observation, `raw/observations/2026-11-18-custom-element-type-key.md`):
  `name` in `element.php` = `type` in layout JSON. Never reuse a native key: `grid` / `grid_item` become
  `custom_grid` / `custom_grid_item`. The `title` shown in the picker is free and may match a native one.

## Folder layout (copy of a native element)

```
<child-theme>/builder/bb_gsap_reveal/
├── element.php          # definition: name, fields, fieldset, defaults, transforms
├── images/icon.svg      # 40×40 icon in the picker
├── images/iconSmall.svg # 20×20 icon in the tree
└── templates/
    ├── template.php     # front-end render
    └── content.php      # plain content (search index, builder "content" context)
```

Best reference: `packages/builder/elements/html/` (minimal) and `countdown/` (fields + fieldset +
transform + JS attribute).

## Goal and the two strategies

Every custom element exists so the **site editor can change texts and images from the builder panel**
without touching code. Anything the editor may want to change is a field (`text`, `editor`, `image`,
`link`…, with `'source' => true` for dynamic content); everything else (markup, GSAP timing) stays in
the template/JS.

1. **Fork a native element** — when the section is "a native element plus something". Copy the folder,
   rename the type keys, keep every native option, add only the new fields and markup. Example: a GSAP
   card grid = fork of `grid` + `grid_item` with an `effect`/`scrub` field and `data-*` attributes.
2. **From scratch** — when the native options are irrelevant. Start from `html/` and declare only the
   fields the editor needs (see the GSAP skeleton below).

## Forking a native element — rename checklist (`grid` → `custom_grid`)

Copy `raw/yootheme_wp_5.0.53/packages/builder/elements/grid/` and `grid_item/` to
`<child>/builder/custom_grid/` and `<child>/builder/custom_grid_item/`, then change exactly these
(verified: outside the element folders no PHP references the `grid_item` element type — the
`'type' => 'grid'` hits in `theme/`, `builder-source/` etc. are field-layout types, not elements):

| File | Line (5.0.53) | Change |
|---|---|---|
| `custom_grid/element.php` | `'name' => 'grid'` | `'name' => 'custom_grid'` (+ `title` as you like) |
| `custom_grid/element.php` | `placeholder.children[].type` (`:54-60`) | `'custom_grid_item'` ×3 |
| `custom_grid/element.php` | `fields.content.item` (`:130`) | `'item' => 'custom_grid_item'` |
| `custom_grid_item/element.php` | `'name' => 'grid_item'` (`:6`) | `'name' => 'custom_grid_item'` |
| both | `'updates' => __DIR__ . '/updates.php'` | remove key and file: migrations rewrite props of legacy versions a new type never had (`inferred` safe to drop) |

Nothing else needs touching: `__DIR__` and `${url:…}` paths are relative to the copied file, the parent
renders children with `$builder->render($child, ['element' => $props])`
(`grid/templates/template.php:115`), so each child uses its own (copied) template, and the item reads
the parent's settings through `$element`. Shared assets such as `~assets/site/js/grid.js` still point at
the parent theme and keep working.

Then **add** what's needed: new keys in `fields`, list them in a `fieldset` tab, default values in
`defaults`, and the extra markup/attributes in the copied templates. Keep the diff small so the fork is
easy to re-sync when YOOtheme updates the native element.

## `element.php` — the keys that matter

From `builder/elements/countdown/element.php` and `html/element.php`:

| Key | Meaning |
|---|---|
| `name` | Type id written into the layout JSON (`"type": "bb_gsap_reveal"`) |
| `title`, `group` | Label and picker group (`basic`, `multiple items`, … or a custom string) |
| `icon`, `iconSmall` | `'${url:images/icon.svg}'`, resolved relative to the element file (`ElementType.php:87`) |
| `element` | `true` = droppable element (items of a multi-item element omit it) |
| `container` | `true` lets it hold child nodes (sections/rows use it) |
| `width` | Width of the edit panel |
| `defaults` | Default prop values |
| `placeholder.props` | Demo values shown when freshly dropped |
| `templates.render` / `templates.content` | `__DIR__ . '/templates/template.php'` etc. |
| `transforms.render` | `function ($node) { … }` — return `false` to skip rendering; place to enqueue scripts |
| `fields` | Prop definitions (`type`: `text`, `textarea`, `editor`, `image`, `select`, `checkbox`, `number`, `range`, `link`, `content-items` …) |
| `fieldset.default` | Tabs layout of the panel; `'${builder.advanced}'` appends the standard Advanced tab |
| `updates` | Optional migration file, only needed once the element has older saved versions |

Standard prop families are reused by reference, so the custom element gets the same General/Advanced
options as the natives: `'margin_top' => '${builder.margin_top}'`, `'animation' => '${builder.animation}'`,
`'visibility' => '${builder.visibility}'`, `'id' => '${builder.id}'`, `'class' => '${builder.cls}'`,
`'attributes' => '${builder.attrs}'`, `'transform' => '${builder.transform}'` (definitions in
`builder/config/builder.php`, see [[props/advanced-group]], [[props/margin]], [[props/animation]]).
`'source' => true` on a field makes it bindable to [[concepts/dynamic-content]].

## Template

`html/templates/template.php` is the minimal contract:

```php
<?php
$el = $this->el('div');
echo $el($props, $attrs, $props['content']);
```

- `$props` = the node's props; `$attrs` = the attributes computed by `ElementTransform`
  (id, class, margin, animation, visibility, custom attributes). **Always pass `$attrs` to the outer
  element** or the General/Advanced options silently stop working.
- `$this->el(tag, ['class' => [...], 'attr' => ...])` supports the `'uk-text-{title_color}'` and
  `'class {@prop}'` conditional syntax used by all native templates; `$this->expr()` builds option
  strings (`countdown/templates/template.php:20-24`).
- The custom `css` field (`.el-element` prefix) works the same way as on natives.

## Loading JS (GSAP) only when the element is on the page

Native pattern, `builder/elements/grid/element.php:118-123`, inside `transforms.render`:

```php
app(Metadata::class)->set('script:builder-grid', [
    'src' => '~assets/site/js/grid.js',
    'type' => 'module',
]);
```

`~theme/...` paths resolve to the **child theme first** when the file exists there
(`theme/src/Listener/LoadChildTheme.php:24-27`), so a child can ship `js/` next to `builder/`.
The `script:<key>` key dedupes: ten instances on one page load the file once.

## Pattern: GSAP section as a builder element (`inferred`)

```php
<?php // <child>/builder/bb_gsap_reveal/element.php
namespace YOOtheme;

return [
    'name' => 'bb_gsap_reveal',
    'title' => 'GSAP Reveal',
    'group' => 'My Project',
    'icon' => '${url:images/icon.svg}',
    'iconSmall' => '${url:images/iconSmall.svg}',
    'element' => true,
    'width' => 500,
    'defaults' => ['effect' => 'fade-up', 'scrub' => false, 'margin_top' => 'default', 'margin_bottom' => 'default'],
    'placeholder' => ['props' => ['title' => 'Titolo', 'content' => 'Testo di esempio.']],
    'templates' => [
        'render' => __DIR__ . '/templates/template.php',
        'content' => __DIR__ . '/templates/content.php',
    ],
    'transforms' => [
        'render' => function ($node) {
            $m = app(Metadata::class);
            $m->set('script:gsap', ['src' => 'https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js', 'defer' => true]);
            $m->set('script:gsap-st', ['src' => 'https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/ScrollTrigger.min.js', 'defer' => true]);
            $m->set('script:bb-gsap', ['src' => '~theme/js/bb-gsap.js', 'defer' => true]);
        },
    ],
    'fields' => [
        'title' => ['label' => 'Title', 'source' => true],
        'content' => ['label' => 'Content', 'type' => 'editor', 'source' => true],
        'image' => ['label' => 'Image', 'type' => 'image', 'source' => true],
        'effect' => ['label' => 'Effect', 'type' => 'select',
            'options' => ['Fade up' => 'fade-up', 'Pin + scrub' => 'pin', 'Parallax' => 'parallax']],
        'scrub' => ['type' => 'checkbox', 'text' => 'Scrub with scroll'],
        'margin_top' => '${builder.margin_top}',
        'margin_bottom' => '${builder.margin_bottom}',
        'visibility' => '${builder.visibility}',
        'name' => '${builder.name}',
        'status' => '${builder.status}',
        'source' => '${builder.source}',
        'id' => '${builder.id}',
        'class' => '${builder.cls}',
        'attributes' => '${builder.attrs}',
        'css' => ['label' => 'CSS', 'type' => 'editor', 'editor' => 'code', 'mode' => 'css',
            'attrs' => ['hints' => ['.el-element']], 'source' => true],
        'transform' => '${builder.transform}',
    ],
    'fieldset' => ['default' => ['type' => 'tabs', 'fields' => [
        ['title' => 'Content', 'fields' => ['title', 'content', 'image']],
        ['title' => 'Settings', 'fields' => ['effect', 'scrub', 'margin_top', 'margin_bottom', 'visibility']],
        '${builder.advanced}',
    ]]],
];
```

```php
<?php // templates/template.php
$el = $this->el('div', [
    'data-bb-gsap' => $props['effect'],
    'data-bb-scrub' => $props['scrub'] ? 'true' : null,
]);

// same 'image' pseudo-tag as image/templates/template.php:15-47 (srcset/thumbnail handled by YOOtheme)
$image = $this->el('image', [
    'class' => ['bb-gsap-media'],
    'src' => $props['image'],
    'alt' => '',
    'thumbnail' => true,
]);
?>
<?= $el($props, $attrs) ?>
    <?php if ($props['image']) : ?><?= $image($props) ?><?php endif ?>
    <?php if ($props['title']) : ?><h2 class="bb-gsap-title"><?= $props['title'] ?></h2><?php endif ?>
    <div class="bb-gsap-content"><?= $props['content'] ?></div>
<?= $el->end() ?>
```

`js/bb-gsap.js` then queries `[data-bb-gsap]` and builds one timeline per node, reading the effect from
the data attribute. Keep `prefers-reduced-motion` and the YOOtheme editor preview in mind: inside the
Customizer iframe the builder re-renders nodes, so re-init on `DOMContentLoaded` alone may miss them
(`inferred`, to verify). The CDN version above is an example; pin whatever the project uses.

## Lessons from a production child theme (`verified`)

Observed on a real YOOtheme Pro 5 install with seven custom elements, see
[[sources/observation-custom-elements-production]].

**Multi-item elements are parent/child pairs.** Parent: `'container' => true`, a
`placeholder.children` list of `['type' => '<child_type>', 'props' => …]`, and a `content` field of
`'type' => 'content-items'` with `'item' => '<child_type>'`, `'title' => '<prop shown in the list>'`
and an optional `'media' => ['type' => 'image', 'item' => ['caption' => 'title', 'image' => 'src']]`
(drag-and-drop images into items). Child: no `element`/`container` keys, its own `fields`, and
`'name' => '${builder.nameItem}'`, `'status' => '${builder.statusItem}'` instead of the parent's. The
template iterates `$children` and reads `$child->props`. Filter disabled items in `transforms.render`:

```php
'render' => function ($node) {
    $node->children = array_values(array_filter(
        $node->children, fn($c) => ($c->props['status'] ?? '') !== 'disabled'));
    return (bool) $node->children;   // false = render nothing
},
```

**`transforms.render` returning `false` hides the element** — use it for "no title and no image yet"
so a freshly dropped element does not print an empty shell.

**Per-element stylesheet, loaded only where used.** Keep `builder/<type>/css/style.css`, register
`wp_register_style("el-<type>", …, filemtime($file))` for each one in a `wp_enqueue_scripts` hook
(`glob(.../builder/*/css/style.css)`), and call `wp_enqueue_style('el-<type>')` at the top of the
element's `template.php`. Ten instances load the file once; pages without the element load nothing.
Version assets with `filemtime()`. Follow [[concepts/uikit-first-styling]]: UIkit classes first,
prefixed + BEM for what is left, tokens in `--prefix-*` variables or the Customizer.

**JS must be idempotent and survive builder re-renders.** Inside the Customizer preview iframe the
builder redraws a node as a *new* DOM element, so a one-shot `DOMContentLoaded` init misses it.
What worked: an `initX(root)` per element that sets `root.dataset.<prefix>Ready` and returns early if
already set; a `scan(document)` on boot; and, only when `window.self !== window.top` (inside the
preview), a `MutationObserver` on `document.body` that scans newly added nodes. Also:

- `gsap.registerPlugin(ScrollTrigger)` once; `gsap.matchMedia()` with a condition such as
  `(min-width: 901px) and (prefers-reduced-motion: no-preference)` so mobile/reduced-motion users get
  a static layout (the markup must already be readable without JS).
- Skip pinned/scrub timelines inside the builder preview; they fight the editor's own scrolling.
- `ScrollTrigger.refresh()` on `window.load` (images change heights); `ignoreMobileResize: true`.
- Scripts loaded with `defer` run **before** `DOMContentLoaded`: boot on `DOMContentLoaded` so GSAP
  from a CDN is already defined. Add a `js` class on `<html>` and hide-before-reveal states only under
  it, so no-JS visitors still see the content.

**`content.php` is not optional.** It is the plain-HTML version of the element used by search and the
builder "content" context; give it the semantic tags (`h1`, `p`, `img`), not the decorative markup.

**Images:** `$this->el('image', ['src' => …, 'alt' => …, 'thumbnail' => true, 'width' => 1200,
'sizes' => '(max-width: 720px) 100vw, 42vw', 'loading' => false])` gets YOOtheme's resizing and
`srcset`; `'loading' => false` + `'fetchpriority' => 'high'` for the above-the-fold hero. Render with
`<?= $image($props) ?>`.

**Declare editor-friendly fields:** a `label` and a `description` on every field (what it does, not
what it is), `'source' => true` for anything dynamic content may fill, and keep line breaks as an
explicit convention (`<br>` in a text field, noted in the description).

**Workflow when files auto-upload (SFTP/deploy on save):** run `php -l <file>` before considering a
PHP edit done — a syntax error in an element or `functions.php` breaks the whole front end — and
`node --check` for JS. Reload the Customizer after adding or renaming an element.

## Gotchas

- Works **only when a child theme is active**; on the parent theme nothing is scanned.
- After adding or renaming an element, reload the Customizer (types are read at boot).
- Layouts store only `type` + props: if the child theme (or the folder) is removed, nodes of that type
  stop rendering. Keep the type key stable once pages use it.
- Generated layout JSON can reference the custom type like any native: `{"type": "bb_gsap_reveal",
  "props": {...}}` — but [[concepts/library-import-version-check]] and the skill validator only know the
  native types, so validation must whitelist custom names.

## Related

[[sources/yootheme-pro-5.0.53-source]] · [[concepts/customizer-less-map]] (the other child-theme hook:
`less/theme.<slug>.less`) · [[props/advanced-group]] · [[concepts/dynamic-content]] · [[concepts/uikit-first-styling]]
