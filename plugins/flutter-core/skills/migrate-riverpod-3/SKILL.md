---
name: migrate-riverpod-3
description: Migrate a Flutter app from Riverpod 2 to Riverpod 3. Use when the user asks to upgrade Riverpod, or hits errors about StateProvider, StateNotifier, AutoDisposeNotifier, FamilyNotifier or valueOrNull after upgrading.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Steps
1. Record the `flutter analyze` and `flutter test` results. Work on a branch.
2. Upgrade every Riverpod package together: `flutter_riverpod`,
   `riverpod_annotation`, `riverpod_generator`.
3. Fix what no longer compiles:

   | Riverpod 2 | Riverpod 3 |
   | --- | --- |
   | `StateProvider`, `StateNotifierProvider`, `ChangeNotifierProvider` | import `package:flutter_riverpod/legacy.dart` |
   | `AutoDisposeNotifier`, `AutoDisposeAsyncNotifier` | `Notifier`, `AsyncNotifier` |
   | `FamilyNotifier` and its `arg` | `Notifier` with a constructor parameter |
   | `CartRef ref` in generated providers | `Ref ref` |
   | `asyncValue.valueOrNull` | `asyncValue.value` |

4. Review what still compiles but behaves differently. These are the real risk:
   - Failed providers retry automatically. Turn it off with `retry` where a repeat
     is harmful, and in tests that expect an error.
   - Providers pause while their widget is off screen.
   - Updates are filtered with `==` everywhere. Changing a list in place no longer
     notifies anyone.
   - Reading a failed provider throws `ProviderException` wrapping the original,
     so `on MyError catch` around it stops matching.
   - Using `ref` after disposal throws. Check `ref.mounted` after an `await`.
5. Move off the legacy import one provider at a time, in later commits.

## Verify before finishing
- Run `dart run build_runner build`, then compare with step 1:
- `flutter analyze` and `flutter test` are no worse than the numbers from step 1.
- Report each item in step 4 as "affected" with a file, or "not affected".
