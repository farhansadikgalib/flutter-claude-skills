---
name: state-management-riverpod
description: Enforce Riverpod conventions in a Flutter app. Use when adding or changing state, providers, notifiers, or when the user mentions Riverpod, providers, AsyncValue, or state management.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- Riverpod only. If you find `BlocProvider`, `GetxController` or a bare
  `setState` holding shared state, stop and flag it. Do not add a second
  state library.
- Providers are generated: `@riverpod` plus build_runner. No hand-written
  `StateProvider` or `StateNotifierProvider`; those live behind legacy imports
  now.
- Anything that awaits is an `AsyncNotifier` and surfaces `AsyncValue`.
- `ref.watch` only inside `build`. In callbacks and listeners, always `ref.read`.
- Mutations go through `AsyncValue.guard` so failures land in state instead of a
  crash log.
- Widgets never construct a repository. They watch a provider.

## Verify before finishing
- Run `dart run build_runner build --delete-conflicting-outputs`.
- Grep for `ref.watch` inside `onPressed` or `onTap` and fix every hit.

## Example
```dart
@riverpod
class Cart extends _$Cart {
  @override
  Future<List<Item>> build() => ref.watch(cartRepoProvider).fetch();

  Future<void> add(Item item) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(cartRepoProvider); // read: we are in a callback
      await repo.add(item);
      return repo.fetch();
    });
  }
}
```
