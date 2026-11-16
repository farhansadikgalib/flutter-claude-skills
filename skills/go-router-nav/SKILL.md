---
name: go-router-nav
description: Keep Flutter navigation typed and safe. Use when adding a route or screen, handling deep links, or when the user mentions go_router, navigation, routing, deep links, or a BuildContext used after an await.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- Routes are declared in one file using typed route classes. No raw path strings
  in widgets.
- Never use a `BuildContext` after an `await` without an
  `if (!context.mounted) return;` guard first.
- Navigation is driven by the router, not by your state library. Do not push a
  route from inside a bloc, a notifier or a controller.
- Every route is reachable by deep link and has at least one test that opens it
  cold.
- Redirects live in the router config, never inside a widget build method.

## Example
```dart
@TypedGoRoute<ProductRoute>(path: '/product/:id')
class ProductRoute extends GoRouteData {
  const ProductRoute({required this.id});
  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ProductScreen(id: id);
}

// At the call site: typed, refactorable, deep-linkable.
Future<void> onTap(BuildContext context) async {
  await context.read<CartCubit>().add(item);
  if (!context.mounted) return; // the await is why this line exists
  const ProductRoute(id: '42').go(context);
}
```
