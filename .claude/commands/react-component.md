---
name: react-component
description: Scaffold a typed, well-structured React functional component from a plain-language description.
---

# react-component Command

## Usage

```
react-component [description]
```

## Examples

```
react-component ProductCard displaying image, title, price, and an add-to-cart button
react-component SearchBar with debounced input and clear button
react-component Modal with backdrop, title slot, and close on Escape
react-component PaginationControls for a page/totalPages/onChange interface
```

## What This Does

1. Parses the description into props, state, and behaviour
2. Determines if the component is server or client (asks if ambiguous)
3. Scaffolds the component following project conventions
4. Adds TypeScript types, accessibility attributes, and a usage example

## Steps Claude Follows

### Step 1 — Parse
- **Props**: what data does it receive?
- **State**: what does it manage internally?
- **Events**: what does it emit to the parent?
- **Side effects**: any fetching, subscriptions, or DOM interaction?

### Step 2 — Classify
- Needs hooks / events / browser APIs → `'use client'`
- Pure display, no interactivity → Server Component (no directive)

### Step 3 — Scaffold
Follow `.claude/templates/react-component.md` exactly.

### Step 4 — Deliver
Output in this order:
1. Component file (complete, copy-paste ready)
2. Props noted with any design decisions
3. Usage example

## Output Format

```tsx
// [ComponentName].tsx
[complete component]
```

```tsx
// Usage
[minimal usage example]
```

**Design decisions:**
- [Any assumption made about props, behaviour, or structure]

---

**Executing command...**

Apply the `react-patterns` and `react-rendering` skills. Parse the description in `$args`. Classify as server or client. Scaffold using the react-component template. Output the complete file then a usage example.
