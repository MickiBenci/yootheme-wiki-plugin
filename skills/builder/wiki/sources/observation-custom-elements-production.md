---
title: observation — custom elements in a production child theme
type: source
status: verified
yootheme_version: "5.0.53"
sources: ["[[concepts/custom-elements]]"]
tags: [source, observation, custom-element, child-theme, gsap]
updated: 2026-12-21
---

# Observation: custom elements in a production child theme

A maintainer built a WordPress child theme on YOOtheme Pro 5 with seven custom builder elements
(hero, photo strip, two multi-item sections with GSAP/ScrollTrigger scroll effects, an order form,
a contact list) following [[concepts/custom-elements]]. The theme runs on a real installation; this
page records what the build confirmed or added. Raw code stays with the maintainer (not
redistributed; no project data is kept in the wiki).

**Confirms:** the loading rule (`<child>/builder/<type>/element.php`), the `$attrs` contract, the
`${builder.*}` field references, fork vs from-scratch, new type keys.

**Adds** (all folded into [[concepts/custom-elements]], *Lessons from a production child theme*):
parent/child pairs with `content-items`, per-element stylesheets, idempotent JS init with builder
preview re-render, `transforms.render` returning a boolean to hide empty elements, `content.php`
for search/SEO, `$this->el('image')` with `thumbnail`/`sizes`/`loading`, `php -l` before upload.

**Also observed:** the project still used project-prefixed custom classes (`bb-*`) for shapes UIkit
cannot express. That motivated [[concepts/uikit-first-styling]]: use UIkit first, prefix and scope
whatever is left.
