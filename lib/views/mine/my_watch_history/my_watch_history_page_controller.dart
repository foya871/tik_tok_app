import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';

import '../../../http/api/api.dart';

class MyWatchHistoryPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  List<Tuple2<String, int>> tabs = const [
    Tuple2("短视频", 2),
    Tuple2("长视频", 1),
    Tuple2("商品", 3),
    Tuple2("帖子", 3),
  ];
  var isNeedRefreshCommunity = false.obs;
  var isNeedRefreshVideoLong = false.obs;
  var isNeedRefreshVideoShort = false.obs;

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  deleteAll() {
    final tabIdx = tabController.index;
    if (tabIdx == 1) {
      Api.deleteMyWatchHistoryPosts().then((value) {
        if (value) {
          isNeedRefreshCommunity.value = true;
        }
      });
    } else {
      Api.deleteMyWatchHistoryVideos().then((value) {
        if (value) {
          if (tabIdx == 0) {
            isNeedRefreshVideoLong.value = true;
          } else {
            isNeedRefreshVideoShort.value = true;
          }
        }
      });
    }
  }
}
