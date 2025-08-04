import 'package:get/get.dart';
import 'package:tik_tok_app/views/douyin/dou_yin_page/discover/dou_yin_discover_tab_controller.dart';

class DouYinDiscoverTabBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DouYinDiscoverTabController());
  }
}
