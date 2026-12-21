---
title: YOOtheme MCP connector — exploration notes
type: source
status: verified
yootheme_version: "5.0.44"
sources: []
tags: [mcp, builder, flat-format, templates, presets]
updated: 2026-12-17
---

# YOOtheme MCP connector — exploration notes

Direct observation session on 2026-12-17. All findings are from live tool calls, not documentation.

## What it is

A remote MCP connector registered through the claude.ai plugin infrastructure. It is **not** a local
server: it does not appear in `~/.claude/settings.json` or any local `settings.json`. No dedicated
process runs on the host machine.

It operates in two modes depending on whether a YOOtheme Builder session is active in the browser.

## Standalone tools (no editor required)

Work unconditionally by calling YOOtheme's cloud CDN:

| Tool | Returns |
|---|---|
| `list_layout_templates` | 655 curated layout templates from 47 official demo sites |
| `get_layout_template(id)` | Complete flat-format document for one template |
| `list_element_presets(type)` | Named presets for one element type (e.g. 14 for `grid`) |
| `get_element_preset(id)` | Complete flat-format document for one preset |
| `get_layout_guidance` | Markdown guide for the editing workflow |

Templates and preset images are served from signed Cloudflare R2 URLs
(`yootheme-downloads.*.r2.cloudflarestorage.com`) with a 24-hour expiry. Never store these URLs
in recipes or the wiki — re-call the tool to get a fresh URL at the moment of use.

## Editor-session tools (require Builder open in browser)

| Tool | Returns |
|---|---|
| `list_documents` | Documents open in connected editor tabs |
| `get_document` | Current state of an open document (flat format) |
| `get_document_schema` | JSON schema for the flat document format |
| `search_components` | Available element types for the connected site |
| `get_component(type)` | Props, `allowedChildren`, `allowedParents` for one type |
| `get_source_schema` | Schema for dynamic content source bindings |
| `propose_document_patch` | Sends an RFC 6902 patch to the open document |
| `propose_document_replacement` | Replaces the entire open document |

## Document format

The connector uses a **flat keyed format** for all documents, templates, and presets. This is
distinct from the nested JSON format used for file import (the Builder's Library import). See
[[concepts/flat-document-format]] for the full specification and the conversion algorithm.

## Template catalogue

**655 templates** across **47 demo sites**, observed on 2026-12-17.

Topics: Artist, Beauty & Fashion, Conference, Consulting & Finance, Creative, Delivery & Supply,
Education, Food & Drink, Health & Fitness, Home & Living, Media & News, Software & Technology,
Travel, Wedding.

Types: Company, E-commerce, Event, Magazine, Personal.

Groups: `layout`, `footer`, `template`, `dropdown`, `dialog`, `search`.

Layout kinds: About, Careers, Case Study, Categories, Contact, Dialog, Dropdown, Error 404, FAQ,
Feature Index, Features, Footer, Gallery, Home, Imprint, Index, Legal, Live Search, Location, Map,
Partners, Person, Portfolio, Post, Post Custom, Price List, Pricing, Schedule, Search, Services, Team.

## Key observation: FAQ uses `description_list`, not `accordion`

The Balou FAQ template (id `b96edf49`, saved at `raw/mcp-template-faq-balou.json`) uses
`description_list` + `description_list_item` with a 1-4 / 3-4 two-column layout, not `accordion`.
The `demo-design-bites` source documents "accordion FAQ" as a separate pattern. Both are valid;
they serve different visual styles. See [[recipes/faq-description-list]].

## Relationship to this wiki

The connector's standalone tools provide **official curated content** (templates, presets) that can
be converted from flat format to nested and filed as wiki recipes. The editor-session tools provide
**live ground truth** (component schemas, actual prop lists) that can supplement or verify
`element-types.md` when a session is active.

The wiki skill's iron rule — every prop must be read in this session — is satisfied by either
source: `element-types.md` (offline) or `get_component` (live).
