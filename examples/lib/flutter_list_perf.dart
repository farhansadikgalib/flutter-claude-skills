import 'package:material_ui/material_ui.dart';

import 'shared.dart';

class Products extends StatelessWidget {
  const Products({super.key, required this.items});
  final List<Item> items;
  @override
  Widget build(BuildContext context) {
    // #region skill
    return CustomScrollView(
      slivers: [
        const SliverAppBar(title: Text('Products'), floating: true),
        SliverFixedExtentList.builder(
          itemExtent: 72, // layout for off-screen rows is skipped entirely
          itemCount: items.length,
          itemBuilder: (context, i) =>
              ProductRow(key: ValueKey(items[i].id), item: items[i]),
        ),
      ],
    );
    // #endregion
  }
}
