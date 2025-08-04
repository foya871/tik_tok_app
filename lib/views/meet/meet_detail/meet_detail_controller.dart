import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/meet/meet_user_detail_model.dart';
import 'package:tik_tok_app/utils/logger.dart';

class MeetDetailController extends GetxController {
  late int meetUserId;

  final PageController pageController = PageController();
  final imageIndex = 0.obs;

  Rx<MeetUserDetailModel?> user = Rx(null);

  bool isLoading = false;

  fetchUserInfo() async {
    final info = await Api.fetchMeetUserDetailById(meetUserId);
    user.value = info;
  }

  networkForUnlockUser(int id) async {
    try {
      await Api.setMeetUserUnlock(id);
      fetchUserInfo();
    } catch (e) {
      logger.e(e);
    }
  }

  bool confirmUnlockUser(MeetUserDetailModel model) {
    networkForUnlockUser(model.meetUserId!);
    return true;
  }

  @override
  void onInit() async {
    super.onInit();
    meetUserId = Get.arguments["meetUserId"];
    fetchUserInfo();
  }
}
