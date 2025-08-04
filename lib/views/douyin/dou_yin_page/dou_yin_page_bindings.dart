import 'package:get/get.dart';

import '../short_video_player/short_video_player_page_bindings.dart';
import 'discover/dou_yin_discover_tab_bindings.dart';
import 'dou_yin_page_controller.dart';

class DouYinPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DouYinPageController());
    DouYinDiscoverTabBindings().dependencies();
    ShortVideoPlayerPageBindings().dependencies();
  }
}
