import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'shared.dart';

// #region skill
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
// #endregion
