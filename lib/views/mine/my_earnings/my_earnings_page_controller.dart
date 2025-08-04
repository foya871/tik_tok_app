import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/mine/earings_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class MyEarningsPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;
  List<Tab> tabs = const [
    Tab(text: "视频收益"),
    Tab(text: "合集收益"),
    Tab(text: "帖子收益"),
  ];
  Map<int, PagingController<int, EaringsModel>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndexes = {
    1: 1, // 视频收益
    2: 1, // 合集收益
    3: 1, // 帖子收益
  };

  Map<int, DateTime?> selectedDate = {
    1: null, // 视频收益
    2: null, // 合集收益
    3: null, // 帖子收益
  };

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  getHttpDatas({required bool isRefresh, required int tabIndex}) async {
    if (!pagingControllers.containsKey(tabIndex)) return;

    if (isRefresh) {
      pageIndexes[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }

    final response = await Api.getUserEaringsData(
      incomeType: tabIndex,
      page: pageIndexes[tabIndex]!,
      date: selectedDate[tabIndex],
    );
    if (response.isNotEmpty) {
      pagingControllers[tabIndex]!
          .appendPage(response, pageIndexes[tabIndex]! + 1);
      pageIndexes[tabIndex] = pageIndexes[tabIndex]! + 1;
    } else {
      pagingControllers[tabIndex]!.appendLastPage([]);
    }
  }
}
