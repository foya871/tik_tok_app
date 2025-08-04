import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/meet/meet_user_detail_model.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/logger.dart';

class NakedChatDetailController extends GetxController {
  late int meetUserId;

  final PageController pageController = PageController();
  final imageIndex = 0.obs;
  RxBool isUnlock = false.obs;

  Rx<MeetUserDetailModel?> user = Rx(null);

  fetchUserInfo() async {
    final info = await Api.fetchMeetUserDetailById(meetUserId);
    user.value = info;
  }

  networkForReservation(int id, String contactDetails) async {
    try {
      final result = await Api.setMeetUserReservation(id, contactDetails);
      if (result == true) {
        isUnlock.value = result;
        EasyToast.show("解锁成功");
      }
    } catch (e) {
      logger.e(e);
    }
  }

  bool confirmReservation(MeetUserDetailModel model, String contact) {
    if (model.unlockGold == null) {
      return false;
    }
    if (model.unlockGold == 0) {
      networkForReservation(model.meetUserId!, contact);
    } else {
      final userService = Get.find<UserService>();
      final canUnlock = userService.checkGold(model.unlockGold!);
      if (canUnlock) {
        networkForReservation(model.meetUserId!, contact);
      } else {
        return false;
      }
    }
    return true;
  }

  @override
  void onInit() async {
    super.onInit();
    meetUserId = Get.arguments["meetUserId"];
    fetchUserInfo();
  }
}
