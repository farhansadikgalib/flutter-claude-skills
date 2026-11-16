---
name: flutter-widget-perf
description: Keep Flutter widget rebuilds narrow. Use when the user mentions jank, dropped frames, slow UI, a laggy screen, unnecessary rebuilds, or asks to optimise a widget, screen, or animation.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- Mark every widget with no dynamic children `const`. If a constructor cannot
  be const, leave a comment saying why.
- Put the listener as deep as the data is used. Never read state in a widget
  that does not itself render that value. Extract a leaf widget instead.
- Never build widgets from a `_buildSomething()` method. Extract a class, so
  Flutter can skip the subtree on rebuild.
- Wrap independently animating subtrees in `RepaintBoundary`.

## Verify before finishing
- Run `flutter analyze` and report any new warnings.
- Say which widgets now rebuild on each state change, and why that set is the
  smallest it can be.

## Example
```dart
// Before. ProductScreen watches the cart, so the whole screen rebuilds.
class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartCountProvider); // rebuild trigger, far too high
    return Scaffold(
      appBar: AppBar(actions: [Badge(label: Text('$count'))]),
      body: const ProductGrid(),
    );
  }
}

// After. Only CartBadge listens, so only CartBadge rebuilds.
class CartBadge extends ConsumerWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      Badge(label: Text('${ref.watch(cartCountProvider)}'));
}
```
