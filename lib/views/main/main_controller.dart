/*
 * @Author: wangdazhuang
 * @Date: 2024-09-12 10:13:12
 * @LastEditTime: 2025-06-30 11:01:19
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /tik_tok_app/lib/views/main/main_controller.dart
 */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/services/storage_service.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/views/mine/mine_page_controller.dart';

import '../../components/announcement/announcement.dart';

enum MainTabName {
  welfareStation,
  douYin,
  preferred,
  community,
  restrictedZone,
  mine
}

class MainController extends GetxController {
  final userService = Get.find<UserService>();
  final storageService = Get.find<StorageService>();

  late final Rx<MainTabName> currentIndexName;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  List<MainTabName> get tabs {
    var prefix = [MainTabName.welfareStation, MainTabName.douYin];
    if (storageService.shortSettingAsHome) {
      prefix = prefix.reversed.toList();
    }
    return [
      ...prefix,
      MainTabName.preferred,
      MainTabName.community,
      MainTabName.restrictedZone,
      MainTabName.mine
    ];
  }

  int get currentTabIndex => tabs.indexOf(currentIndexName.value);

  void changeMainTabByName(MainTabName name) {
    final i = tabs.indexOf(name);
    if (i >= 0) {
      changeMainTabIndex(i);
    }
  }

  /// 请勿直接使用
  /// [changeMainTabByName]
  Future<void> changeMainTabIndex(int i) async {
    final name = tabs[i];
    if (name != currentIndexName.value) {
      currentIndexName.value = name;
      await Get.find<UserService>().updateAPIUserInfo();
      Get.find<MinePageController>().reloadMineInfo();
    }
  }

  @override
  void onInit() {
    currentIndexName = tabs[2].obs; // 默认第一个
    showAllEntranceAds();
    Get.find<UserService>().getOnlineService();
    userService.updateAPIAssetsInfo();
    Api.fetchAILink();
    super.onInit();
  }
}
