import 'package:material_ui/material_ui.dart';

import 'shared.dart';

class AddButton extends StatelessWidget {
  const AddButton({super.key, required this.item, required this.onAdd});
  final Item item;
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) {
    // #region skill
    // The tooltip is also the screen reader label, and IconButton is already
    // 48x48. Reach for Semantics only when no Material widget fits.
    return IconButton(
      tooltip: 'Add ${item.name} to cart',
      onPressed: onAdd,
      icon: const Icon(Icons.add_shopping_cart),
    );
    // #endregion
  }
}
