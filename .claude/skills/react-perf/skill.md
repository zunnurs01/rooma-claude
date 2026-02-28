---
name: react-perf
description: Activates when optimizing React components or diagnosing render performance. Enforces correct use of memoization, lazy loading, and concurrent features.
auto_invoke: true
tags: [react, performance, memo, useMemo, useCallback, lazy, Suspense]
---

# React Performance Skill

## Triggers
- User mentions re-renders, performance, memo, lazy, Suspense, profiling, or slow UI
- Reviewing a component that passes callbacks or objects as props to children
- User asks about code splitting or loading states

## Do Not Trigger
- General React component design with no performance concern raised
- Server-side or build tooling performance (different domain)

## Core Rules

**Memoize at the right level**
- `React.memo` — wrap when parent re-renders frequently and props are stable
- `useMemo` — expensive pure computations only; not for object identity alone
- `useCallback` — stable function refs passed to memoized children or used in dep arrays

**Inline literals break memoization**
```tsx
// ❌ new object reference every render → child always re-renders
<Chart config={{ color: 'red' }} />

// ✅ stable reference
const config = useMemo(() => ({ color: 'red' }), [])
<Chart config={config} />
```

**Code split at boundaries** — `lazy()` + `Suspense` at route level or heavy component level; not for small components

**Defer non-urgent updates**
- `startTransition` — mark state update as non-urgent (keeps UI responsive)
- `useDeferredValue` — defer a derived value from props you don't own

**Virtualize long lists** — render only visible rows; never render 1000+ DOM nodes

**Measure before optimizing** — use React DevTools Profiler to confirm a render problem exists before adding `memo`

> Full detail: `@react-optimizer` or `react-optimize [component]`
