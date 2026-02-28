# Template: React Component Scaffold

Base scaffold for a typed React functional component.
Used by `react-component` command and `@react-architect` agent.

---

```tsx
// [ComponentName].tsx
// Replace all [PLACEHOLDER] values.

// Add 'use client' only if this component uses hooks, events, or browser APIs.
// Remove for Server Components.
'use client'

import { type ReactNode } from 'react'

// ── Types ────────────────────────────────────────────────────────────────────

interface [ComponentName]Props {
  // Required props
  [requiredProp]: [type]

  // Optional props
  [optionalProp]?: [type]

  // Slot props
  children?: ReactNode
  className?: string

  // Event handlers
  on[Action]?: ([param]: [type]) => void
}

// ── Component ────────────────────────────────────────────────────────────────

export function [ComponentName]({
  [requiredProp],
  [optionalProp],
  children,
  className,
  on[Action],
}: [ComponentName]Props) {
  // Local state (only if needed — prefer lifting state up)
  // const [[state], set[State]] = useState<[type]>([initialValue])

  // Derived values (extract from render body for readability)
  // const [derived] = [computation based on props/state]

  // Effects (only for external sync — subscriptions, DOM, timers)
  // useEffect(() => {
  //   [setup]
  //   return () => { [cleanup] }
  // }, [[deps]])

  // Handlers
  function handle[Action]([param]: [type]) {
    on[Action]?.([param])
  }

  return (
    <div
      className={className}
      // Add role and aria-* only when using non-semantic elements
    >
      {children}
    </div>
  )
}

// ── Subcomponents (compound pattern — only if needed) ─────────────────────

// [ComponentName].[Slot] = function [Slot]({ children }: { children: ReactNode }) {
//   return <div>{children}</div>
// }
```

---

## Rules

| Rule | Reason |
|---|---|
| `export function`, not `export default` | Named exports are easier to refactor and import |
| Props interface above component | Readable at a glance |
| No logic inside JSX | Extract to named variables or handlers |
| `className` always optional | Caller can extend styles |
| Cleanup in `useEffect` return | Prevents memory leaks |
| No anonymous components | Stable display name for DevTools |

## Server Component Variant

Remove `'use client'`, all hooks, and event handlers:

```tsx
// [ComponentName].tsx  (Server Component — no directive needed)

interface [ComponentName]Props {
  [prop]: [type]
}

// Can be async for server-side data fetching
export async function [ComponentName]({ [prop] }: [ComponentName]Props) {
  // const data = await fetch[Something]([prop])

  return (
    <div>
      {/* render data */}
    </div>
  )
}
```
