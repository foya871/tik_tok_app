import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/announcement/announcement.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tuple/tuple.dart';

import '../../services/storage_service.dart';
import '../douyin/dou_yin_page/dou_yin_page_controller.dart';
import '../main/main_controller.dart';

class MinePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();
  final storageService = Get.find<StorageService>();
  var isFirstShow = false.obs;
  List<Tuple2<String, String>> list1 = [];
  RxList<Tuple3<String, String, String>> functionList =
      <Tuple3<String, String, String>>[].obs;
  List<Tuple3<String, String, String>> list2 = [];

  final double safeTabarHight =
      kToolbarHeight + MediaQuery.of(Get.context!).padding.top;
  RxDouble signTextHight = 18.0.obs;
  String appUrl = "";
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  int curIndex = 0;
  int get userId => userService.user.userId ?? 0;

  @override
  void onInit() {
    super.onInit();
    _addAllFunctionList();
  }

  reloadMineInfo() {
    // 更新 functionList 中"我的作品"的值
    final index = functionList.indexWhere((item) => item.item2 == "我的作品");
    if (index != -1) {
      functionList[index] = Tuple3(
        functionList[index].item1,
        functionList[index].item2,
        '${userService.user.workNum}部',
      );
    }
    update();
  }

  @override
  void onReady() {
    super.onReady();
    getAppUrl();
  }

  onClick(String title) {
    switch (title) {
      case '登录':
        Get.toNamed(Routes.login);
        break;
      case '会员中心':
        Get.toVip(
          fromPosition: Jump2VipPageReportFromPositionTypeEnum.mineVipEntry,
        );
        break;
      case '金币充值':
        Get.toWallet(
          fromPosition: Jump2VipPageReportFromPositionTypeEnum.mineGoldEntry,
        );
        break;
      case '签到福利':
        final homeContoller = Get.find<MainController>();
        homeContoller.changeMainTabByName(MainTabName.douYin);
        storageService.setTabbarIndex(4);
        try {
          final controller = Get.find<DouYinPageController>();
          controller.tabbarIndex.value = 4;
          controller.tabController.animateTo(4);
        } catch (_) {}
      case '我的喜欢':
        Get.toNamed(Routes.myCollection);
        break;
      case '我的购买':
        Get.toNamed(Routes.myPurchase);
        break;
      case '我的作品':
        Get.toNamed(Routes.myworkspage);
        break;
      case '粉丝':
        Get.toNamed(Routes.myFollows);
        break;
      case '关注':
        Get.toNamed(Routes.myAttentions);
        break;
      case '获赞':
        Get.toNamed(Routes.minesmessagelike);
        break;
      case '评价':
        Get.toNamed(Routes.minesmessagecomment);
        break;
      case '分享推广':
        Get.toShare();
        break;
      case '我的帖子':
        Get.toNamed(Routes.myPosts);
        break;
      case '观看历史':
        Get.toNamed(Routes.mywatchvideohistory);
        break;
      case '在线客服':
        kOnLineService();
        break;
      case '我的下载':
        Get.toNamed(Routes.myCache);
        break;
      case '应用中心':
        if (appUrl.isEmpty) {
          showToast("暂无应用推荐");
        } else {
          // jumpExternalAddress(appUrl, null);
        }
        break;
      case '官方粉丝群':
        Get.toNamed(Routes.officialGroup);
        break;
      case '消息中心':
        Get.toNamed(Routes.minesmessageinformation);
        break;
      case '编辑资料':
        if (userService.user.account == null ||
            userService.user.account!.isEmpty) {
          Get.toNamed(Routes.login);
        } else {
          Get.toNamed(Routes.setting);
        }
        break;
      case '设置':
        if (userService.user.account == null ||
            userService.user.account!.isEmpty) {
          Get.toNamed(Routes.login);
        } else {
          Get.toNamed(Routes.setting);
        }
        break;
      case '替换桌面图标':
        Get.toNamed(Routes.changeicon);
        break;
      case '红包记录':
        Get.toNamed(Routes.redRevelopesReceiveRecored);
        break;
      default:
        break;
    }
  }

  // cell 列表
  _addAllFunctionList() {
    functionList.addAll([
      const Tuple3(AppImagePath.mine_cell_signin, "签到福利", '丰厚奖励等你来'),
      Tuple3(AppImagePath.mine_cell_mywork, "我的作品", '${userService.user.ua}部'),
      const Tuple3(AppImagePath.mine_cell_like, "我的喜欢", ""),
      const Tuple3(AppImagePath.mine_cell_purchase, "我的购买", ""),
      if (!kIsWeb) const Tuple3(AppImagePath.mine_cell_download, "我的下载", ""),
      const Tuple3(AppImagePath.mine_cell_history, "观看历史", ""),
      const Tuple3(AppImagePath.mine_cell_share, "分享推广", '去分享'),
      const Tuple3(AppImagePath.mine_cell_redbake, "红包记录", ''),
      const Tuple3(AppImagePath.mine_cell_group, "官方粉丝群", ""),
      const Tuple3(AppImagePath.mine_cell_customer, "在线客服", ""),
      if (!kIsWeb)
        const Tuple3(AppImagePath.mine_cell_iconchange, "替换桌面图标", ""),
    ]);
  }

  getAppUrl() {
    Api.fetchAnnouncement(type: 1).then((value) {
      if (value is AnnouncementModel) {
        appUrl = value.appCenterUrl!;
      }
    });
  }
}
