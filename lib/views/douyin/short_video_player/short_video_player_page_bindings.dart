import 'package:get/get.dart';
import 'package:tik_tok_app/views/douyin/short_video_player/common/short_v_p_cell_controller.dart';
import 'package:tik_tok_app/views/douyin/short_video_player/short_video_player_page_controller.dart';

class ShortVideoPlayerPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.create(() => ShortVideoPlayerPageController());
    Get.create(() => ShortVPCellController());
  }
}
