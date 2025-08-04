import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/model/video_base_model.dart';

import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';

class VideoResultPageController extends GetxController {
  String keyword;
  bool isShortVideo;
  VideoResultPageController(this.keyword, this.isShortVideo);

  final pageSize = 10;

  var loadType = 1; //  1-最新 2-最热

  int get searchType => isShortVideo ? 1 : 3;

  /// 长视频分页控制器
  final PagingController<int, VideoBaseModel?> pagingController =
      PagingController(firstPageKey: 1);

  /// 长视频刷新控制器

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('写下你的评论…');

  StreamSubscription? subscription;

  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.VIDEO_LIST_INSERT);

  @override
  void onInit() {
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
    pagingController.addPageRequestListener((pageKey) {
      loadData(pageKey);
    });
    subscription = EventBusInst.listen<SearchEvent>((event) {
      keyword = event.keyword;
      pagingController.refresh();
    });
  }

  @override
  onClose() {
    subscription?.cancel();
    commTextController.dispose();
    pagingController.dispose();
    super.onClose();
  }

  Future<void> loadData(int pageKey) async {
    try {
      final result = await httpInstance.get(
        url: 'search/keyWord',
        queryMap: {
          'searchWord': keyword,
          'searchType': searchType,
          'loadType': loadType,
          'page': pageKey,
          'pageSize': pageSize
        },
      );

      List<dynamic> dynamicList = result["videoList"] ?? [];

      List<VideoBaseModel> videoList =
          dynamicList.map((e) => VideoBaseModel.fromJson(e)).toList();

      final combined = _insertAds<VideoBaseModel?>(
        videoList,
        pageKey,
        interval: intervalNum,
      );

      if (combined.isEmpty || combined.length < pageSize) {
        pagingController.appendLastPage(videoList);
        return;
      }

      pagingController.appendPage(combined, pageKey + 1);
    } catch (e) {
      pagingController.error = e;
    }
  }

  List<T?> _insertAds<T>(List<T> items, int pageKey, {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    List<T?> combined = [];
    int offset = pageKey * 10; // 假设每页固定数量
    for (int i = 0; i < items.length; i++) {
      combined.add(items[i]);
      int globalIndex = offset + i;
      if ((globalIndex + 1) % interval == 0) {
        // 每5个普通项后插入广告
        combined.add(null);
      }
    }
    return combined;
  }
}
