import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'shared.dart';
import 'state_management_bloc.dart';

part 'go_router_nav.g.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context) => Scaffold(body: Text('Product $id'));
}

// #region skill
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
// #endregion
