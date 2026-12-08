---
name: migrate-getx-to-bloc
description: Move a Flutter app from GetX to Bloc, one feature at a time. Use when the user wants to replace, remove or migrate away from GetX, or convert a GetxController to a cubit.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Steps
1. Record the `flutter analyze` and `flutter test` results. Work on a branch.
2. List what the app takes from GetX: state, injection, navigation, translations,
   storage, HTTP. Each needs a replacement. Show the list before changing code.
3. Pick one leaf feature, one nothing else depends on. Write tests for what it
   does today, before you touch it.
4. Convert that feature:

   | GetX | Bloc |
   | --- | --- |
   | `GetxController` | `Cubit` |
   | several `.obs` fields | one sealed state class |
   | `Obx` | `BlocBuilder`, or `BlocSelector` for one value |
   | `ever`, `once` | `BlocListener` |
   | `debounce` worker | `Bloc` with an event transformer |
   | `onInit` / `onClose` | constructor / `close()` |
   | `Bindings` + `Get.lazyPut` | `BlocProvider(create:)` on the route |
   | `Get.find` | constructor parameter |
   | `Get.snackbar`, `Get.to` in a controller | a state, handled by `BlocListener` |

5. Run the tests, commit, then take the next feature. GetX and Bloc may share the
   app meanwhile, but never one feature.
6. Navigation goes last: swap `GetMaterialApp` only when nothing calls `Get.to`.
7. Remove `get` from `pubspec.yaml`.

## Verify before finishing
- After each feature: no `package:get/` import is left in its folder.
- `flutter analyze` and `flutter test` are no worse than the numbers from step 1.
