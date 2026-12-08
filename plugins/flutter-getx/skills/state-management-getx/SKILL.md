---
name: state-management-getx
description: Enforce GetX conventions in a Flutter app. Use when adding or changing state, controllers, bindings, or when the user mentions GetX, GetxController, Obx, or state management.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- GetX only, and only for state and dependencies. Do not mix in Riverpod or
  Bloc.
- State lives in a `GetxController`, never in a widget. One controller per
  feature, registered with `Get.lazyPut` inside a `Bindings` class wired to the
  route.
- Never call `Get.put` inside `build`. That is how controllers leak.
- Wrap the smallest widget that reads an observable in `Obx`. An `Obx` around a
  whole screen rebuilds the whole screen and defeats the point.
- Controllers never import Material. If a controller
  needs `BuildContext`, the logic is in the wrong layer.
- Avoid `Get.context` and global navigation helpers in feature code. Pass
  `BuildContext` explicitly so the widget stays testable.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Confirm every controller is created by a binding and disposed with its route,
  not torn down by hand.

## Example
```dart
class CartController extends GetxController {
  CartController(this._repo);
  final CartRepo _repo;

  final items = <Item>[].obs;
  final loading = false.obs;

  Future<void> add(Item item) async {
    loading.value = true;
    try {
      await _repo.add(item);
      items.assignAll(await _repo.fetch());
    } finally {
      loading.value = false; // always clears, even on throw
    }
  }
}

class CartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CartController(Get.find<CartRepo>()));
  }
}

// In the view, Obx wraps the badge only. Not the AppBar, not the screen:
//   Obx(() => Badge(label: Text('${controller.items.length}')))
```
