import 'package:get/get.dart';

import 'controller.dart';

class GoldCoinBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GoldCoinController>(() => GoldCoinController());
  }
}
