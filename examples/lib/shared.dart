// Types the examples lean on. Not shown in any skill.
import 'package:material_ui/material_ui.dart';

class Item {
  const Item({required this.id, required this.name, required this.imageUrl});
  factory Item.fromJson(Map<String, dynamic> json) => Item(
    id: json['id'] as String,
    name: json['name'] as String,
    imageUrl: json['imageUrl'] as String,
  );
  final String id;
  final String name;
  final String imageUrl;
  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'imageUrl': imageUrl};
}

class AppError implements Exception {
  const AppError(this.message);
  final String message;
}

abstract interface class CartRepo {
  Future<void> add(Item item);
  Future<List<Item>> fetch();
}

class ProductRow extends StatelessWidget {
  const ProductRow({super.key, required this.item});
  final Item item;
  @override
  Widget build(BuildContext context) => ListTile(title: Text(item.name));
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(message),
      TextButton(onPressed: onRetry, child: const Text('Retry')),
    ],
  );
}
