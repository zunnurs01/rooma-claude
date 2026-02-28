---
name: ui-typography
description: Enforces Refactoring UI typography principles — type scales, line height, letter spacing, and font pairing — whenever text styling or font decisions are discussed.
auto_invoke: true
tags: [ui, typography, fonts, type-scale, readability]
---

# Typography Skill

## Triggers
- Font choices, size scales, or type system design
- Questions about line-height, letter-spacing, or paragraph width
- Reviewing or creating text-heavy UI components

## Do Not Trigger
- Non-text visual elements (icons, images, color alone)
- React state, hooks, or component logic

## Core Rules

1. **Use a modular type scale** — define 5–7 sizes (xs through 4xl); avoid arbitrary px values.
2. **Line-height is proportional** — body text: 1.5–1.6; headings: 1.1–1.25; short labels: 1.0.
3. **Tighter tracking for headings** — `letter-spacing: -0.02em` for large headings; loosen for small caps.
4. **Limit to 2 typefaces** — one for UI/headings, one for body (or a single variable font).
5. **Constrain line length** — 60–75 characters per line for readable prose; use `max-width: 65ch`.
6. **Don't use font-size alone for hierarchy** — pair with weight and color changes.
7. **Avoid system fonts for branded UI** — choose an explicit font stack matching the product tone.

> Full detail: `@ui-designer` or `/ui-audit`
