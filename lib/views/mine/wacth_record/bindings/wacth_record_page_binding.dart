import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_comics_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_community_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_connotation_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_fiction_controllder.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_picture_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_video_controller.dart';
import 'package:get/get.dart';

class WacthRecordPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => WacthRecordCommunityController(),
    );
    Get.lazyPut(
      () => WacthRecordComicsController(),
    );
    Get.lazyPut(
      () => WacthRecordFictionController(),
    );
    Get.lazyPut(
      () => WacthRecordPictureController(),
    );

    Get.lazyPut(
      () => WacthRecordConnotationController(),
    );
    Get.lazyPut(
      () => WacthRecordVideoController(videoMark: 2),
      tag: "2",
    );
    Get.lazyPut(
      () => WacthRecordVideoController(videoMark: 3),
      tag: "3",
    );
  }
}
