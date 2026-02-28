# Template: React Custom Hook Scaffold

Base scaffold for a typed, testable custom hook.
Used by `react-hook` command.

---

```tsx
// use[Name].ts
// Replace all [PLACEHOLDER] values.

import { useCallback, useEffect, useRef, useState } from 'react'

// ── Types ────────────────────────────────────────────────────────────────────

interface Use[Name]Options {
  [optionProp]?: [type]   // with default in destructure below
}

interface Use[Name]Return {
  [returnedValue]: [type]
  [returnedState]: [type]
  [handler]: ([param]: [type]) => void
}

// ── Hook ─────────────────────────────────────────────────────────────────────

export function use[Name](
  [requiredParam]: [type],
  { [optionProp] = [defaultValue] }: Use[Name]Options = {},
): Use[Name]Return {

  // State
  const [[state], set[State]] = useState<[type]>([initialValue])

  // Refs (for values needed in effects without triggering re-render)
  // const [ref] = useRef<[type]>([initialValue])

  // Stable handlers (useCallback only when passed as prop or used in dep array)
  const [handler] = useCallback(([param]: [type]) => {
    // [implementation]
  }, [[deps]])

  // Effects
  useEffect(() => {
    // [setup — subscriptions, timers, external sync]

    return () => {
      // [cleanup — always cancel/unsubscribe here]
    }
  }, [[deps]])

  return {
    [returnedValue]: [state],
    [returnedState]: [state],
    [handler],
  }
}
```

---

## Dependency Array Rules

| Situation | Rule |
|---|---|
| Effect reads a prop or state | Add to dep array |
| Effect reads a ref | Do NOT add — refs are stable |
| Effect calls a handler from props | Add handler to dep array |
| Effect should run once on mount | `[]` — but verify nothing is read inside |
| No dep array | Runs every render — almost always wrong |

## Cleanup Checklist

Always return a cleanup function when the effect:
- Sets a timer (`clearTimeout` / `clearInterval`)
- Opens a subscription (`unsubscribe()`)
- Starts an async operation (set a cancelled flag)
- Adds a DOM event listener (`removeEventListener`)

## Async Pattern (avoids state update after unmount)

```tsx
useEffect(() => {
  let cancelled = false

  async function load() {
    const result = await fetch[Something]([param])
    if (!cancelled) set[State](result)
  }

  load()
  return () => { cancelled = true }
}, [[deps]])
```

## Test Scaffold

```tsx
// use[Name].test.ts
import { renderHook, act } from '@testing-library/react'
import { use[Name] } from './use[Name]'

describe('use[Name]', () => {
  it('returns initial state', () => {
    const { result } = renderHook(() => use[Name]([defaultParam]))
    expect(result.current.[returnedValue]).toBe([expectedInitial])
  })

  it('[action] updates [state]', async () => {
    const { result } = renderHook(() => use[Name]([param]))
    act(() => { result.current.[handler]([arg]) })
    expect(result.current.[returnedValue]).toBe([expectedValue])
  })

  it('cleans up on unmount', () => {
    const { unmount } = renderHook(() => use[Name]([param]))
    unmount()
    // assert no errors / subscriptions remain
  })
})
```
