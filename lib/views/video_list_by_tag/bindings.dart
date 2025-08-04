import 'package:get/get.dart';

import 'controller.dart';

class VideoListByTagBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoListByTagController());
  }
}
