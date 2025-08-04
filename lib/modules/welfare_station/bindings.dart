import 'package:get/get.dart';

import 'controller.dart';

class WelfareStationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WelfareStationController());
  }
}
