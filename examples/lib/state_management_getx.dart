import 'package:get/get.dart';

import 'shared.dart';

// #region skill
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
// #endregion
