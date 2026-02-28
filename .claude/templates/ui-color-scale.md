# Template: Color Scale

Scaffold for a full HSL color scale (50–900). Used by `@ui-color-architect` and `/ui-color`.

---

## CSS Custom Properties

```css
/* [COLOR_NAME] — [BRAND_DESCRIPTION] */
--color-[COLOR_NAME]-50:  hsl([HUE], [SAT_LOW]%,  96%);
--color-[COLOR_NAME]-100: hsl([HUE], [SAT_MED]%,  90%);
--color-[COLOR_NAME]-200: hsl([HUE], [SAT_MED]%,  80%);
--color-[COLOR_NAME]-300: hsl([HUE], [SAT_HIGH]%, 67%);
--color-[COLOR_NAME]-400: hsl([HUE], [SAT_HIGH]%, 55%);
--color-[COLOR_NAME]-500: hsl([HUE], [SAT_HIGH]%, 45%);  /* anchor */
--color-[COLOR_NAME]-600: hsl([HUE], [SAT_HIGH]%, 35%);
--color-[COLOR_NAME]-700: hsl([HUE], [SAT_MED]%,  26%);
--color-[COLOR_NAME]-800: hsl([HUE], [SAT_MED]%,  18%);
--color-[COLOR_NAME]-900: hsl([HUE], [SAT_LOW]%,  12%);
```

## Tailwind Config Extension

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        '[COLOR_NAME]': {
           50: 'hsl([HUE], [SAT_LOW]%,  96%)',
          100: 'hsl([HUE], [SAT_MED]%,  90%)',
          200: 'hsl([HUE], [SAT_MED]%,  80%)',
          300: 'hsl([HUE], [SAT_HIGH]%, 67%)',
          400: 'hsl([HUE], [SAT_HIGH]%, 55%)',
          500: 'hsl([HUE], [SAT_HIGH]%, 45%)',
          600: 'hsl([HUE], [SAT_HIGH]%, 35%)',
          700: 'hsl([HUE], [SAT_MED]%,  26%)',
          800: 'hsl([HUE], [SAT_MED]%,  18%)',
          900: 'hsl([HUE], [SAT_LOW]%,  12%)',
        },
      },
    },
  },
}
```

## Rules / Notes
- Replace `[HUE]` with a single integer (0–360)
- `[SAT_LOW]` — saturation at extremes (50, 900): typically 10–20% less than anchor
- `[SAT_MED]` — mid saturation (100–200, 700–800): typically 5–10% less than anchor
- `[SAT_HIGH]` — anchor saturation (300–600): full brand saturation
- Grey scales use `[SAT_HIGH]` of 8–15% regardless of brand saturation
- Never use `hsl(0, 0%, …)` — always give grey a hue
- Verify: 500 on white ≥ 4.5:1 contrast; 700+ on white always passes
