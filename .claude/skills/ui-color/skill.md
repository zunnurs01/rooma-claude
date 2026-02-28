---
name: ui-color
description: Enforces Refactoring UI color system principles — HSL palettes, shade scales, and semantic usage — whenever colors, palettes, or theming are discussed.
auto_invoke: true
tags: [ui, color, palette, hsl, design-system]
---

# Color System Skill

## Triggers
- Choosing or reviewing UI color values, palette definitions, or themes
- Questions about background, text, border, or accent colors
- Building or auditing a design token or color system

## Do Not Trigger
- CSS animations, transitions, or layout-only discussions
- API or component logic discussions

## Core Rules

1. **Use HSL** — define all colors in HSL; hue, saturation, and lightness are independently adjustable.
2. **Build full scales (50–900)** — every color needs at minimum 9 shades before use in UI.
3. **Never use true black or true white** — use `hsl(220,13%,13%)` and `hsl(220,14%,97%)`.
4. **Greys need a hue** — cool (`hsl(220,…)`) or warm (`hsl(35,…)`); pure `hsl(0,0%,…)` looks flat.
5. **Limit palette** — 1 primary, 1 accent, 1–2 semantic (danger, success), and a grey scale.
6. **Accessible contrast** — text on background must meet WCAG AA (4.5:1 body, 3:1 large text).
7. **Use lightness jumps, not new hues** — tints and shades come from lightness, not hue shifts.

> Full detail: `@ui-color-architect` or `/ui-color`
