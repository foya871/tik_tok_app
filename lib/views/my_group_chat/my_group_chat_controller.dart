import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/search/chit_chat_list_model.dart';
import 'package:tuple/tuple.dart';

class MyGroupChatController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;
  final List<Tuple2<String, int>> tabs = const [
    Tuple2("加入的群聊", 3),
    Tuple2("创建的群聊", 4),
  ];
  final RxInt index = 0.obs;

  final refreshController = EasyRefreshController();

  Map<int, PagingController<int, ChitChatListModel>> pagingControllers = {
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1),
  };

  Map<int, int> pageIndexes = {
    3: 1,
    4: 1,
  };

  void fetchGroupChatList({required bool isRefresh, required int type}) async {
    if (!pagingControllers.containsKey(type)) return;

    if (isRefresh) {
      pageIndexes[type] = 1;
      pagingControllers[type]!.refresh();
    }

    final resp = await Api.fetchGroupChatList(type, pageIndexes[type]!, 20);

    if (resp.isNotEmpty) {
      pagingControllers[type]!.appendPage(resp, pageIndexes[type]!);
      pageIndexes[type] = pageIndexes[type]! + 1;
    } else {
      pagingControllers[type]!.appendLastPage([]);
    }
  }

  networkForCreateGroupChat() {
    Api.createGroupChat("roomLogo", "roomName");
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    ever(index, (index) {
      tabController.animateTo(index);
    });
  }
}
