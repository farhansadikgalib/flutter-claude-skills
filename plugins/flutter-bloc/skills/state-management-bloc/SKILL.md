---
name: state-management-bloc
description: Enforce flutter_bloc conventions in a Flutter app. Use when adding or changing state, blocs, cubits, events, or when the user mentions Bloc, Cubit, BlocBuilder, or state management.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- flutter_bloc only. No Riverpod providers, no `GetxController`, no shared
  state in `setState`.
- One bloc or cubit per feature. Use `Cubit` unless you need a traceable event
  stream, then use `Bloc`.
- States are sealed and immutable. Model loading, loaded, empty and failure as
  separate states, not as nullable fields on one class.
- Widgets never call `emit`. They add an event or call a cubit method.
- `BlocBuilder` wraps the smallest widget that uses the state. Reach for
  `BlocSelector` or `buildWhen` the moment a rebuild is wider than the data.
- Side effects such as snackbars and navigation go in `BlocListener`, never in
  `builder`.
- `context.read` in callbacks, `context.watch` in build. Never the reverse.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Every new bloc or cubit gets a `blocTest` covering one success and one
  failure path.
- Confirm no `emit` is called after `close`.

## Example
```dart
sealed class CartState {
  const CartState();
}

final class CartLoading extends CartState {
  const CartLoading();
}

final class CartEmpty extends CartState {
  const CartEmpty();
}

final class CartLoaded extends CartState {
  const CartLoaded(this.items);
  final List<Item> items;
}

final class CartFailed extends CartState {
  const CartFailed(this.error);
  final AppError error;
}

class CartCubit extends Cubit<CartState> {
  CartCubit(this._repo) : super(const CartLoading());
  final CartRepo _repo;

  Future<void> add(Item item) async {
    emit(const CartLoading());
    try {
      await _repo.add(item);
      final items = await _repo.fetch();
      if (isClosed) return; // the user left while we were waiting
      emit(items.isEmpty ? const CartEmpty() : CartLoaded(items));
    } on AppError catch (e) {
      if (!isClosed) emit(CartFailed(e)); // never escapes the cubit
    }
  }
}

// BlocSelector, so only the badge rebuilds and not the screen.
class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocSelector<CartCubit, CartState, int>(
        selector: (state) => state is CartLoaded ? state.items.length : 0,
        builder: (context, count) => Badge(label: Text('$count')),
      );
}
```
