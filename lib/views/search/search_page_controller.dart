import 'dart:async';

import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/storage_service.dart';

import '../../model/search/hot_search_word_model.dart';
import '../../model/search/rank_classify_model.dart';

class SearchPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final service = Get.find<StorageService>();

  TextEditingController searchTextController = TextEditingController();
  List<String> history = <String>[];
  var keyWord = ''.obs;

  // RxList<ClassifyHotModel> tags = <ClassifyHotModel>[].obs;
  final guessSearchWord = <String>[].obs;
  final hotWord = <HotSearchWordModel>[].obs;
  var classify = RxList<RankClassifyModel>.empty(growable: true);

  TabController? tabController;
  var tabIndex = 0.obs;
  var rankData = RxList.empty(growable: true);

  StreamSubscription? subscription;

  @override
  void onInit() {
    history = service.history;
    getGuessSearch();
    getHotSearchRank();
    super.onInit();
    if (history.isEmpty == true) {
      service.initHistory();
    }
    subscription = EventBusInst.listen<SearchEvent>((event) {
      addHistory(event.keyword);
      // history = service.history;
      update(['history']);
    });
  }

  startToSearch(String key) {
    if (key.isEmpty) {
      return;
    }
    keyWord.value = key;
    addHistory(key);
    history = service.history;
    Get.toSearchResult(key);
    update(['history']);
  }

  void addHistory(String v) {
    if (v.isNotEmpty && service.history.contains(v)) {
      service.history.remove(v);
      history.remove(v);
      update(['history']);
    }
    history.insert(0, v);
    service.setHistory(v);
  }

  void clearHistory() {
    history = [];
    service.deleteHistory();
    update(['history']);
  }

  Future<void> getGuessSearch() async {
    final result = await httpInstance.get(url: '/search/guessSearch');
    List<dynamic> list = result["data"] ?? [];
    guessSearchWord.value = list.map((e) => e.toString()).toList();
  }

  void getHotSearchRank() {
    httpInstance
        .get(
            url: '/search/hotSearchRank', complete: HotSearchWordModel.fromJson)
        .then((value) {
      hotWord.value = value;
    });
  }

  @override
  void dispose() {
    subscription?.cancel();
    searchTextController.dispose();
    tabController?.dispose();
    Get.delete<SearchPageController>(tag: "search_page", force: true);
    super.dispose();
  }
}
