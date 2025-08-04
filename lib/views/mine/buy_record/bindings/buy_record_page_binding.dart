import 'package:get/get.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_record_comics_controller.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_record_community_controller.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_record_connotation_controller.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_record_fiction_controllder.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_record_picture_controller.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_record_video_controller.dart';

class BuyRecordPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => BuyRecordCommunityController(),
    );
    Get.lazyPut(
      () => BuyRecordComicsController(),
    );
    Get.lazyPut(
      () => BuyRecordFictionController(),
    );
    Get.lazyPut(
      () => BuyRecordPictureController(),
    );

    Get.lazyPut(
      () => BuyRecordConnotationController(),
    );
    Get.lazyPut(
      () => BuyRecordVideoController(videoMark: 2),
      tag: "2",
    );
    Get.lazyPut(
      () => BuyRecordVideoController(videoMark: 3),
      tag: "3",
    );
  }
}
