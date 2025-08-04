import 'package:get/get.dart';
import 'package:tik_tok_app/modules/video_comment_module/controller.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';
import 'player/player_controller.dart';

class VideoPlayByVideoIdBinding extends Bindings {
  @override
  void dependencies() {
    int videoId = int.parse(Get.parameters['videoId'] ?? '0');

    Get.lazyPut(() => PlayerController(),
        tag: Utils.generatePlayerControllerTag(videoId));

    Get.lazyPut(() => VideoCommentController(videoId: videoId),
        tag: Utils.generateVideoCommentControllerTag(videoId));

    Get.lazyPut(() => VideoPlayByVideoIdController(videoId: videoId),
        tag: Utils.generateVideoPlayControllerTag(videoId));
  }
}
