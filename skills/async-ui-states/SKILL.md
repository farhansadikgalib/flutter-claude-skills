---
name: async-ui-states
description: Make every async Flutter screen handle loading, error, empty and data. Use when wiring a screen to a future or stream, or when the user mentions a spinner, blank screen, loading state, or error handling in the UI.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
Every async surface renders four states. No exceptions, no TODOs.
- loading: a skeleton matching the final layout if it can run past 300ms. A bare
  `CircularProgressIndicator` is a fallback, not a default.
- error: one sentence the user can act on, plus a retry control. Never the raw
  exception.
- empty: a designed state with a next action, not a blank `Container`.
- data: the real thing.

## Also
- The loading state must not change the layout height, or the screen jumps when
  data lands.
- Retry re-runs the request. It does not pop the route.

## Example
```dart
items.when(
  loading: () => const ProductListSkeleton(itemCount: 6),
  error: (e, _) => ErrorView(
    message: e.toUserMessage(), // never e.toString()
    onRetry: () => ref.invalidate(cartProvider),
  ),
  data: (items) => items.isEmpty
      ? const EmptyCartView()
      : ProductList(items: items),
)
```

In Bloc the same four states are a `switch` over the sealed state inside
`BlocBuilder`. In GetX it is an `Obx` over a status field. The rule does not
change: four states, every time.
