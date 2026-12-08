---
name: state-management-riverpod
description: Enforce Riverpod conventions in a Flutter app. Use when adding or changing state, providers, notifiers, or when the user mentions Riverpod, providers, AsyncValue, or state management.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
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
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Run `dart run build_runner build`.

## Example
```dart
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
```
