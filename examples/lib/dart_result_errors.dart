import 'package:material_ui/material_ui.dart';

import 'shared.dart';

// #region skill
sealed class Result<T> {
  const Result();
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.error);
  final AppError error;
}

// The repository is the boundary: exceptions stop here.
class ItemRepository {
  const ItemRepository(this._fetchJson);
  final Future<Map<String, dynamic>> Function(String id) _fetchJson;

  Future<Result<Item>> byId(String id) async {
    try {
      return Ok(Item.fromJson(await _fetchJson(id)));
    } on Exception catch (e, stack) {
      debugPrint('byId($id) failed: $e\n$stack'); // logged, not swallowed
      return const Err(AppError('Could not load this item. Try again.'));
    }
  }
}

// No default clause: a new variant is a compile error here, not a surprise.
Widget itemView(Result<Item> result) => switch (result) {
      Ok(:final value) => Text(value.name),
      Err(:final error) => Text(error.message),
    };
// #endregion
