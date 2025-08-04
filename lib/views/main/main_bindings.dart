/*
 * @Author: wangdazhuang
 * @Date: 2025-01-15 18:39:28
 * @LastEditTime: 2025-03-24 17:15:52
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @Description: 
 * @FilePath: /tik_tok_app/lib/views/main/bindings/main_bindings.dart
 */
import 'package:tik_tok_app/modules/fiction_list/controller.dart';
import 'package:tik_tok_app/modules/restricted_zone/bindings.dart';
import 'package:tik_tok_app/modules/video_station_list/video_station_list_controller.dart';
import 'package:tik_tok_app/modules/welfare_station/bindings.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';
import 'package:tik_tok_app/views/douyin/dou_yin_page/dou_yin_page_controller.dart';
import 'package:tik_tok_app/views/douyin/focus_page/focus_page_controller.dart';
import 'package:tik_tok_app/views/douyin/short_video_player/short_video_player_page_bindings.dart';
import 'package:tik_tok_app/views/douyin/signin_page/signin_page_controller.dart';
import 'package:tik_tok_app/views/live/live_page_controller.dart';
import 'package:tik_tok_app/views/main/main_controller.dart';
import 'package:tik_tok_app/views/mine/mine_page_controller.dart';

import 'package:get/get.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<DouYinPageController>(() => DouYinPageController());
    Get.lazyPut<SigninPageController>(() => SigninPageController());
    Get.lazyPut<FocusPageController>(() => FocusPageController());
    Get.lazyPut<MinePageController>(() => MinePageController());

    //直播
    Get.lazyPut<LivePageController>(() => LivePageController());

    Get.lazyPut<CommunityPageController>(() => CommunityPageController());

    Get.lazyPut<VideoStationListController>(() => VideoStationListController());
    Get.lazyPut<FictionListController>(() => FictionListController());

    WelfareStationBinding().dependencies();

    RestrictedZoneBindings().dependencies();

    // 短视频
    ShortVideoPlayerPageBindings().dependencies();
  }
}
