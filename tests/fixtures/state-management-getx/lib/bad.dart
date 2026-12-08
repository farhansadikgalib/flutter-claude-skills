import 'package:material_ui/material_ui.dart';
class C extends GetxController {}
class V extends StatelessWidget {
  Widget build(BuildContext context) {
    Get.put(C());
    return Obx(() => Scaffold());
  }
}
