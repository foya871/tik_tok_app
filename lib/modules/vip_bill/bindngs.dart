import 'package:get/get.dart';

import 'controller.dart';

class VipBillBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VipBillController());
  }
}
