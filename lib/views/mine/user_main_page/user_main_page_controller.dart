import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/routes/routes.dart';

import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../http/api/api.dart';
import '../../../model/user/user_info_model.dart';

class UserMainPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final int userId;
  UserMainPageController(this.userId);

  final user = UserInfo.fromJson({}).obs;
  final tabs = ['视频', '收藏'];
  final userTabs = ['视频', '动态'];
  late final TabController tabController;
  RxDouble signTextHight = 18.0.obs;

  RxInt workScore = 0.obs;

  final double safeTabarHight =
      kToolbarHeight + MediaQuery.of(Get.context!).padding.top;

  StreamSubscription? subscription;

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
    subscription = EventBusInst.listen<FollowEvent>((event) {
      if (event.toUserId == userId) {
        user.update((val) {
          val!.attentionHe = event.isAttention;
        });
      }
    });
  }

  @override
  void onClose() {
    tabController.dispose();
    subscription?.cancel();
    super.onClose();
  }

  @override
  void onReady() {
    if (userId == 0) {
      Get.back();
      return;
    }
    queryUserInfo();
    super.onReady();
  }

  Future<bool?> queryUserInfo() async {
    final resp = await Api.getUserInfo(userId: userId);
    if (resp is UserInfo) {
      user.value = resp;
      workScore.value = resp.worksScore ?? 0;
      return true;
    } else {
      return false;
    }
  }

  onClick(String title) {
    switch (title) {
      case '关注':
        attentionUser();
        break;
      // case '私信':
      //   Get.toPrivateChatMessage(
      //       logo: user.value.logo ?? "",
      //       name: user.value.nickName ?? "",
      //       userid: user.value.userId ?? 0);
      //   break;
      // case '关注列表':
      //   break;
      // case '粉丝列表':
      //   break;
      default:
        break;
    }
  }

  attentionUser() async {
    SmartDialog.showLoading(msg: '操作中...');
    if (user.value.attentionHe!) {
      //取消关注
      final rs = await Api.cancelAttentionUser(user.value.userId!);
      if (rs) {
        user.update((val) {
          val!.attentionHe = false;
        });
        EventBusInst.fire(FollowEvent(user.value.userId ?? 0, false));
      }
    } else {
      //关注
      final rs = await Api.attentionUser(user.value.userId!);
      if (rs) {
        user.update((val) {
          val!.attentionHe = true;
        });
        EventBusInst.fire(FollowEvent(user.value.userId ?? 0, true));
      }
    }
    SmartDialog.dismiss();
  }

  scoreUser() async {
    SmartDialog.showLoading(msg: '操作中...');
    //关注
    final rs = await Api.scoreUser(user.value.userId!, workScore.value);
    if (rs) {
      user.update((val) {
        val!.worksScore = workScore.value;
        val.scoreFlag = true;
      });
    }
    SmartDialog.dismiss();
  }
}
