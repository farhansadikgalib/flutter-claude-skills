import 'package:material_ui/material_ui.dart';

import 'shared.dart';

class Thumb extends StatelessWidget {
  const Thumb({super.key, required this.item});
  final Item item;
  @override
  Widget build(BuildContext context) {
    // #region skill
    final dpr = MediaQuery.devicePixelRatioOf(context);

    return Image.network(
      item.imageUrl,
      width: 120,
      height: 120,
      fit: BoxFit.cover,
      // Decode at 120pt, not at 2000px. One dimension only: setting both
      // squashes any source that is not square.
      cacheWidth: (120 * dpr).round(),
      frameBuilder: (_, child, frame, _) =>
          frame == null ? const SizedBox.square(dimension: 120) : child,
      errorBuilder: (_, _, _) => const SizedBox.square(
        dimension: 120,
        child: Icon(Icons.broken_image),
      ),
    );
    // #endregion
  }
}
