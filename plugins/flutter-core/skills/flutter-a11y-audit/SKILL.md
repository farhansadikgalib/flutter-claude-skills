---
name: flutter-a11y-audit
description: Check Flutter UI for accessibility problems. Use when adding a button, icon, image or form, or when the user mentions accessibility, a11y, screen readers, Semantics, tap targets, contrast or text scaling.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- Icon-only buttons need a `tooltip` or a `Semantics` label. An icon is not a
  label.
- Minimum tap target is 48x48 logical pixels, padding included.
- Images that carry meaning need a `semanticLabel`. Decorative ones are marked
  `excludeFromSemantics`.
- Nothing may overflow at `TextScaler.linear(2.0)`. Test it.
- Decorative animation respects reduced motion. Android sets
  `MediaQuery.disableAnimations`; iOS sets only
  `AccessibilityFeatures.reduceMotion`. Check both.
- Colour is never the only signal for state. Pair it with an icon or text.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Report the text scale you tested at and whether anything clipped.

## Example
```dart
// The tooltip is also the screen reader label, and IconButton is already
// 48x48. Reach for Semantics only when no Material widget fits.
return IconButton(
  tooltip: 'Add ${item.name} to cart',
  onPressed: onAdd,
  icon: const Icon(Icons.add_shopping_cart),
);
```
