---
name: dart-result-errors
description: Keep Dart error handling explicit and exhaustive. Use when writing a repository, data source or use case, or when the user mentions error handling, exceptions, try/catch, Result types or failures.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- Repositories return a sealed `Result<T>` with an `Ok` and an `Err` variant.
  Exceptions do not cross a layer boundary.
- An empty `catch` block is never acceptable. Log it or rethrow it.
- Switch on results exhaustively. No `default:` clause, so the compiler catches
  the next variant you add.
- Error types carry a user-facing message. Widgets never format exceptions.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Run `flutter analyze`. A non-exhaustive switch is an error, not a warning.

## Example
```dart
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
```
