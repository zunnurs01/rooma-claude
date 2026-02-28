# Template: Spacing and Sizing Scale

Scaffold for a consistent spacing and sizing system. Used by `@ui-designer` and `@ui-polisher`.

---

## CSS Custom Properties

```css
/* Spacing Scale — base unit: [BASE]px */
--space-1:  [BASE * 0.25]px;   /*  [EXAMPLE: 2px]  — hairline */
--space-2:  [BASE * 0.5]px;    /*  [EXAMPLE: 4px]  — tight */
--space-3:  [BASE * 0.75]px;   /*  [EXAMPLE: 6px]  — snug */
--space-4:  [BASE]px;           /*  [EXAMPLE: 8px]  — base */
--space-5:  [BASE * 1.5]px;    /*  [EXAMPLE: 12px] — compact */
--space-6:  [BASE * 2]px;      /*  [EXAMPLE: 16px] — default */
--space-8:  [BASE * 3]px;      /*  [EXAMPLE: 24px] — comfortable */
--space-10: [BASE * 4]px;      /*  [EXAMPLE: 32px] — spacious */
--space-12: [BASE * 6]px;      /*  [EXAMPLE: 48px] — section */
--space-16: [BASE * 8]px;      /*  [EXAMPLE: 64px] — page */
--space-20: [BASE * 10]px;     /*  [EXAMPLE: 80px] — hero */
```

## Tailwind Config Extension

```js
// tailwind.config.js — using default 4px base
module.exports = {
  theme: {
    extend: {
      spacing: {
        // Tailwind's default scale already covers most needs.
        // Only extend for project-specific semantic tokens:
        'section': '[SECTION_VALUE]',   // e.g. '6rem'
        'hero':    '[HERO_VALUE]',      // e.g. '10rem'
      },
    },
  },
}
```

## Type Scale Reference

```css
/* Type Scale — use rem, base 16px */
--text-xs:   0.75rem;    /*  12px — captions, labels */
--text-sm:   0.875rem;   /*  14px — secondary body */
--text-base: 1rem;       /*  16px — body */
--text-lg:   1.125rem;   /*  18px — large body */
--text-xl:   1.25rem;    /*  20px — small headings */
--text-2xl:  1.5rem;     /*  24px — section headings */
--text-3xl:  1.875rem;   /*  30px — page headings */
--text-4xl:  2.25rem;    /*  36px — display */
```

## Rules / Notes
- `[BASE]` is typically 4px (Tailwind default) or 8px (material-style)
- Never use arbitrary pixel values — map all spacing to scale tokens
- Inline spacing (between icon and label): `--space-2` or `--space-3`
- Component padding: `--space-4` to `--space-6`
- Section gaps: `--space-12` to `--space-16`
- Grouping rule: items in the same group ≤ `--space-4` apart; separate groups ≥ `--space-8`
