import 'package:get/get.dart';

import 'controller.dart';

class VipModuleBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VipModuleController>(() => VipModuleController());
  }
}
