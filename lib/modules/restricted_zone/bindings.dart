import 'package:get/get.dart';

import 'controller.dart';

class RestrictedZoneBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RestrictedZoneController(), tag: 'isProhibit_true');
    Get.lazyPut(() => RestrictedZoneController(isProhibit: false),
        tag: 'isProhibit_false');
  }
}
