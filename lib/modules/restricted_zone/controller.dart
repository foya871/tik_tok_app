import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/video_classify_model/video_classify_model.dart';
import 'package:tik_tok_app/services/user_service.dart';

class RestrictedZoneController extends GetxController {
  final bool isProhibit;

  RestrictedZoneController({this.isProhibit = true});

  final userService = Get.find<UserService>();

  bool get canWatch =>
      isProhibit == false || [6, 7, 8].contains(userService.user.vipStatus);

  final RxList<VideoClassifyModel> classifys = <VideoClassifyModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _getVideoClassifyList();
  }

  Future<void> _getVideoClassifyList() async {
    try {
      final result = await httpInstance.get(
        url: "video/classify/classifyList",
        queryMap: {"isProhibit": isProhibit},
        complete: VideoClassifyModel.fromJson,
      );

      if (result.isNotEmpty) {
        classifys.value = result ?? [];
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
