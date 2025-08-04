import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/services/storage_service.dart';
import 'package:tik_tok_app/utils/ad_utils.dart';
import 'package:tik_tok_app/utils/enum.dart';

class SearchResultPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final searchApiUrl = 'search/keyWord';

  final storageService = Get.find<StorageService>();

  AdPlaceEnum longVideoAdPlace = AdPlaceNameEnum.VIDEO_LIST_INSERT;

  final longVideoAdInterval =
      AdUtils.interval(AdPlaceNameEnum.VIDEO_LIST_INSERT);

  AdPlaceEnum shortVideoAdPlace = AdPlaceNameEnum.VIDEO_LIST_INSERT;

  final shortVideoAdInterval =
      AdUtils.interval(AdPlaceNameEnum.VIDEO_LIST_INSERT);

  AdPlaceEnum dynamicVideoAdPlace = AdPlaceNameEnum.VIDEO_LIST_INSERT;

  final dynamicVideoAdInterval =
      AdUtils.interval(AdPlaceNameEnum.VIDEO_LIST_INSERT);

  TextEditingController searchTextController = TextEditingController();

  /// 搜索类型
  List<Tab> tabs = const [
    Tab(text: "抖阴"),
    Tab(text: "优选"),
    Tab(text: "帖子"),
    Tab(text: "闲聊骚"),
    Tab(text: "小说"),
    Tab(text: "漫画"),
    Tab(text: "精选写真"),
  ].obs;

  /// 搜索关键字
  final keyWord = "".obs;

  late TabController tabController;

  @override
  void onInit() {
    String initKeyWord = Get.arguments['keyWord'];
    searchTextController.text = initKeyWord;
    tabController = TabController(length: tabs.length, vsync: this);
    keyWord.value = initKeyWord;
    super.onInit();
  }

  void updateSearchKeyWord(String key) {
    keyWord.value = key;
    cacheSearchKeyWord();
    EventBusInst.fire(SearchEvent(key));
  }

  ///
  updateUI(String key) {
    searchTextController.text = key;
    updateSearchKeyWord(key);
  }

  void resetSearchKeyWord() {
    updateSearchKeyWord(searchTextController.text);
  }

  void cacheSearchKeyWord() {
    if (keyWord.value.isNotEmpty &&
        storageService.history.contains(keyWord.value)) {
      storageService.history.remove(keyWord.value);
    }
    storageService.setHistory(keyWord.value);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
}
