---
name: ui-hierarchy
description: Enforces visual hierarchy principles — sizing, weight, contrast, and spatial relationships — whenever UI layout or component structure is discussed.
auto_invoke: true
tags: [ui, hierarchy, spacing, contrast, sizing]
---

# Visual Hierarchy Skill

## Triggers
- Designing or reviewing UI components, layouts, or screens
- Discussions about font size, weight, contrast, or spacing
- Questions about what to emphasize or de-emphasize visually

## Do Not Trigger
- Backend, API, or data-layer discussions
- React state/rendering questions (→ react-patterns skill)

## Core Rules

1. **Size signals importance** — primary actions and headings must be visually larger than secondary ones.
2. **Weight before color** — use font-weight for hierarchy; color is secondary signal only.
3. **Limit emphasis levels** — no more than 3 distinct visual weights on one screen.
4. **De-emphasize, don't just emphasize** — reducing secondary weight is as powerful as bolding primary.
5. **Spacing groups related items** — closer spacing implies relationship; increase spacing to separate sections.
6. **Don't use grey text on colored backgrounds** — reduce opacity of the text color instead.
7. **Label + value pairs** — the value is usually more important than its label; style accordingly.

> Full detail: `@ui-designer` or `/ui-audit`
