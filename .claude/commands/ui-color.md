---
name: ui-color
description: Generates a complete HSL color palette with 9-shade scales for primary, grey, and semantic colors from a brand description or anchor color.
---

# /ui-color Command

## Usage
```
/ui-color [brand description or HSL anchor]
```

## Examples
```
/ui-color indigo SaaS dashboard
/ui-color hsl(221, 83%, 53%)
/ui-color warm earthy tones for a wellness app
```

## What This Does
1. Derives or accepts an anchor brand color (description or explicit HSL)
2. Generates full 9-shade scales (50–900) for primary, grey, and semantic colors
3. Verifies WCAG AA contrast ratios for key text/background combinations
4. Outputs CSS custom properties and a Tailwind config extension

## Output Format
```css
/* Primary */
--color-primary-50:  hsl(...);
--color-primary-100: hsl(...);
/* ... through 900 */

/* Grey */
--color-grey-50: hsl(...);
/* ... */

/* Semantic */
--color-danger-500:  hsl(...);
--color-success-500: hsl(...);
--color-warning-500: hsl(...);
```

```js
// tailwind.config.js extend.colors
colors: {
  primary: { 50: 'hsl(...)', ..., 900: 'hsl(...)' },
  grey:    { 50: 'hsl(...)', ..., 900: 'hsl(...)' },
}
```

---

**Executing command...**

The user has provided `$args` as a brand description or anchor color. Invoke `@ui-color-architect` to generate a complete color system for `$args`. If `$args` is empty, ask: "Describe your brand color or provide an HSL value (e.g. `hsl(221, 83%, 53%)`)."
