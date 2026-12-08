import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'state_management_riverpod.dart';

final cartCountProvider = Provider<int>(
  (ref) => ref.watch(cartProvider).value?.length ?? 0,
);

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox();
}

// #region skill
// Before. SlowProductScreen watches the cart, so the whole screen rebuilds.
class SlowProductScreen extends ConsumerWidget {
  const SlowProductScreen({super.key});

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
class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(actions: const [CartBadge()]),
        body: const ProductGrid(),
      );
}

class CartBadge extends ConsumerWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      Badge(label: Text('${ref.watch(cartCountProvider)}'));
}
// #endregion
