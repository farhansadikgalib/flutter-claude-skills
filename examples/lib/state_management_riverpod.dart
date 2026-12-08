import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'shared.dart';

part 'state_management_riverpod.g.dart';

@riverpod
CartRepo cartRepo(Ref ref) => throw UnimplementedError('override in main');

// #region skill
@riverpod
class Cart extends _$Cart {
  @override
  Future<List<Item>> build() => ref.watch(cartRepoProvider).fetch();

  Future<void> add(Item item) async {
    final repo = ref.read(cartRepoProvider); // read: we are in a callback
    state = const AsyncLoading();
    final next = await AsyncValue.guard(() async {
      await repo.add(item);
      return repo.fetch();
    });
    if (!ref.mounted) return; // the user left while we were waiting
    state = next;
  }
}
// #endregion
