import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/auto_refresh/refresh_change_notifier.dart';
import '../../../model/blogger/collection_cell_model.dart';
import 'blogger_collection_state.dart';

class BloggerCollectionLogic extends GetxController
    with GetSingleTickerProviderStateMixin {
  final BloggerCollectionState state = BloggerCollectionState();

  ///1-播放最多 2-收藏最多 3-购买最多 4-视频最多
  late var tabController =
      TabController(length: state.tabs.length, vsync: this);

  @override
  void onReady() {
    tabController.addListener(() {
      state.tabIndex.value = tabController.index;
      if (!tabController.indexIsChanging) {
        state.refreshController.requestRefresh();
      }
    });
    super.onReady();
  }

  var page = 1;
  void loadCollection(bool refresh) {
    if (refresh) {
      page = 1;
    }
    httpInstance
        .get(
            url: '/video/choice/allList',
            queryMap: {
              "page": page,
              "pageSize": 10,
              "sortType": state.tabIndex.value + 1
            },
            complete: CollectionCellModel.fromJson)
        .then((result) {
      page++;
      RefreshChangeNotifier.loadData(
          refresh, state.refreshListener, state.data, result);
    });
  }
}
