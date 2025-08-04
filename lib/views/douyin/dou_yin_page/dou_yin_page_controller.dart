import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/storage_service.dart';
import '../../../services/user_service.dart';
import '../signin_page/signin_page_controller.dart';

class DouYinPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final tabs = ["同城", "关注", "最新", "最热", "签到"];
  RxInt tabbarIndex = 2.obs;
  late TabController tabController;
  final StorageService storageService = Get.find<StorageService>();
  late final StreamSubscription _settingsListModeSubs;
  late final Rx<bool> shortSettingListMode;
  @override
  void onInit() {
    super.onInit();
    tabbarIndex.value = 2;

    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 2);

    tabController.addListener(() async {
      // TabController 的 animation.value 变化时会触发多次监听
      // 只在 animation 完成时进行处理
      if (!tabController.indexIsChanging) {
        return;
      }
      tabbarIndex.value = tabController.index;
      if (tabController.index == 4) {
        final controller = Get.find<SigninPageController>();
        //刷新每日任务
        await Get.find<UserService>().updateAPIUserInfo();
        controller.getDailyFitList();
      }
    });
    shortSettingListMode = storageService.shortSettingListMode.obs;
    _settingsListModeSubs = storageService.listen(
      StorageKey.shortSettingListMode,
      (_) => _handleSettingsEvents(),
    );
  }

  @override
  void onReady() {
    super.onReady();
    update();
  }

  void _handleSettingsEvents() {
    shortSettingListMode.value = storageService.shortSettingListMode;
  }

  @override
  void dispose() {
    tabController.dispose();
    storageService.setTabbarIndex(0);
    _settingsListModeSubs.cancel();
    super.dispose();
  }
}
