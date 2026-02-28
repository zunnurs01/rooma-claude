---
name: react-rendering
description: Activates when working with React rendering models, Suspense, concurrent features, or server/client component boundaries.
auto_invoke: true
tags: [react, rendering, suspense, server-components, concurrent, hydration, RSC]
---

# React Rendering Skill

## Triggers
- User mentions SSR, RSC, server components, hydration, Suspense, streaming, or transitions
- Working in a Next.js App Router or similar RSC-capable framework
- User asks about when/why a component re-renders

## Do Not Trigger
- Pure client-side component design with no rendering model concern
- Build or bundler configuration

## Core Rules

**Reconciliation** — React diffs by component type and position; changing type at the same position unmounts and remounts

**Server Components (RSC)** — run on server only; no hooks, no event handlers, no browser APIs; can be async; reduce client bundle

**Client Components** — add `'use client'` at the top; required for hooks, state, events, browser APIs; boundary is the file, not the component

**Push the boundary down** — keep as much as possible as Server Components; add `'use client'` only where interactivity begins
```tsx
// ✅ only the interactive leaf is a client component
<Page>              {/* server */}
  <Header />        {/* server */}
  <LikeButton />    {/* 'use client' */}
</Page>
```

**Suspense boundaries** — wrap async data fetching and `lazy()` components; place boundaries where a loading state makes UX sense, not just to silence errors

**Hydration** — server and client must render identical output on first pass; mismatches cause full client re-render; avoid `Date.now()`, `Math.random()`, or browser-only APIs in initial render

**Transitions** — `startTransition` tells React the update is non-urgent; React can interrupt it to handle urgent input (typing, clicking)

> Full detail: `@react-architect` or `@react-reviewer`
