import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'shared.dart';
import 'state_management_riverpod.dart';

extension on Object {
  String toUserMessage() =>
      this is AppError ? (this as AppError).message : 'Something went wrong.';
}

class ProductListSkeleton extends StatelessWidget {
  const ProductListSkeleton({super.key, required this.itemCount});
  final int itemCount;
  @override
  Widget build(BuildContext context) => SizedBox(height: 72.0 * itemCount);
}

class EmptyCartView extends StatelessWidget {
  const EmptyCartView({super.key});
  @override
  Widget build(BuildContext context) => const Text('Your cart is empty');
}

class ProductList extends StatelessWidget {
  const ProductList({super.key, required this.items});
  final List<Item> items;
  @override
  Widget build(BuildContext context) => ListView.builder(
    itemCount: items.length,
    itemBuilder: (_, i) => ProductRow(item: items[i]),
  );
}

// #region skill
class CartView extends ConsumerWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(cartProvider).when(
            loading: () => const ProductListSkeleton(itemCount: 6),
            error: (e, _) => ErrorView(
              message: e.toUserMessage(), // never e.toString()
              onRetry: () => ref.invalidate(cartProvider),
            ),
            data: (items) => items.isEmpty
                ? const EmptyCartView()
                : ProductList(items: items),
          );
}
// #endregion
