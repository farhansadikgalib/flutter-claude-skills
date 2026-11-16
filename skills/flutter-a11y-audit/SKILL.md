---
name: flutter-a11y-audit
description: Check Flutter UI for accessibility problems. Use when adding a button, icon, image or form, or when the user mentions accessibility, a11y, screen readers, Semantics, tap targets, contrast or text scaling.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- Icon-only buttons need a `tooltip` or a `Semantics` label. An icon is not a
  label.
- Minimum tap target is 48x48 logical pixels, padding included.
- Images that carry meaning need a `semanticLabel`. Decorative ones are marked
  `excludeFromSemantics`.
- Nothing may overflow at `TextScaler.linear(2.0)`. Test it.
- Respect `MediaQuery.of(context).disableAnimations` before running a decorative
  animation.
- Colour is never the only signal for state. Pair it with an icon or text.

## Verify before finishing
- Report the text scale you tested at and whether anything clipped.

## Example
```dart
Semantics(
  button: true,
  label: 'Add ${item.name} to cart',
  child: InkWell(
    onTap: onAdd,
    child: const SizedBox(
      width: 48, // tap target, not just the icon box
      height: 48,
      child: Icon(Icons.add_shopping_cart),
    ),
  ),
)
```
