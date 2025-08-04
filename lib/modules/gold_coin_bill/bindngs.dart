import 'package:get/get.dart';

import 'controller.dart';

class GoldCoinBillBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GoldCoinBillController());
  }
}
