---
name: state-management-bloc
description: Enforce flutter_bloc conventions in a Flutter app. Use when adding or changing state, blocs, cubits, events, or when the user mentions Bloc, Cubit, BlocBuilder, or state management.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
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
- Every new bloc or cubit gets a `blocTest` covering one success and one
  failure path.
- Confirm no `emit` is called after `close`.

## Example
```dart
class CartCubit extends Cubit<CartState> {
  CartCubit(this._repo) : super(const CartLoading());
  final CartRepo _repo;

  Future<void> add(Item item) async {
    emit(const CartLoading());
    try {
      await _repo.add(item);
      emit(CartLoaded(await _repo.fetch()));
    } on AppError catch (e) {
      emit(CartFailed(e)); // the failure never escapes the cubit
    }
  }
}

// In the tree: BlocSelector so only the badge rebuilds, not the screen.
BlocSelector<CartCubit, CartState, int>(
  selector: (state) => state is CartLoaded ? state.items.length : 0,
  builder: (context, count) => Badge(label: Text('$count')),
)
```
