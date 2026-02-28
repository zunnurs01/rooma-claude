---
name: ui-polish
description: Applies Refactoring UI finishing touches — shadows, borders, radius, empty states, and interaction states — to a structurally sound component or screen.
---

# /ui-polish Command

## Usage
```
/ui-polish [component description or code]
```

## Examples
```
/ui-polish card component with title, body text, and a CTA button
/ui-polish navigation bar with logo, links, and a sign-in button
/ui-polish form input with label, placeholder, and error state
```

## What This Does
1. Reviews the component for finishing-touch opportunities across all visual layers
2. Applies shadow, border, radius, color accent, and interaction state improvements
3. Returns a checklist of applied and recommended techniques
4. Includes CSS/Tailwind snippets for each change

## Output Format
```
## Polish Report: [Component Name]

### Applied
- [Technique]: `[CSS/Tailwind snippet]`

### Recommended
- [Technique]: [Reason + snippet]

### Skipped
- [Technique]: [Why not applicable]
```

---

**Executing command...**

The user has provided `$args` describing a UI component. Invoke `@ui-polisher` to apply Refactoring UI finishing touches to `$args`. If `$args` is empty, ask: "What component should I polish?"
