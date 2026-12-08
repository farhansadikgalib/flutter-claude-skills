---
name: go-router-nav
description: Keep Flutter navigation typed and safe. Use when adding a route or screen, handling deep links, or when the user mentions go_router, navigation, routing, deep links, or a BuildContext used after an await.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- Routes are declared in one file using typed route classes, each
  `with` its generated mixin. No raw path strings
  in widgets.
- Never use a `BuildContext` after an `await` without an
  `if (!context.mounted) return;` guard first.
- Navigation is driven by the router, not by your state library. Do not push a
  route from inside a bloc, a notifier or a controller.
- Every route is reachable by deep link and has at least one test that opens it
  cold.
- Redirects live in the router config, never inside a widget build method.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Run `dart run build_runner build`, then `flutter analyze`. Fix every
  `use_build_context_synchronously`.

## Example
```dart
@TypedGoRoute<ProductRoute>(path: '/product/:id')
class ProductRoute extends GoRouteData with $ProductRoute {
  const ProductRoute({required this.id});
  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ProductScreen(id: id);
}

final router = GoRouter(routes: $appRoutes); // generated from the annotations

// At the call site: typed, refactorable, deep-linkable.
Future<void> addThenOpen(BuildContext context, Item item) async {
  await context.read<CartCubit>().add(item);
  if (!context.mounted) return; // the await is why this line exists
  ProductRoute(id: item.id).go(context);
}
```
