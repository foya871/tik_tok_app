import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/model/picture_cell_model/picture_cell_model.dart';

import '../../../repositories/picture.dart';
import '../../../utils/enum.dart';
import '../../../utils/init_ad_vertisement_info.dart';

class CommunityPicturePageController extends GetxController
    with GetTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, dynamic> pagingControllers =
      PagingController(firstPageKey: 1);
  int pageSize = 20;

  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.PORTRAY_LIST);

  @override
  void onInit() {
    // loadData(page: 1, isRefresh: true);
    super.onInit();
    pagingControllers.addPageRequestListener((pageKey) {
      loadData(page: pageKey, isRefresh: false);
    });
  }

  @override
  void onClose() {
    super.onClose();
    pagingControllers.dispose();
    refreshController.dispose();
  }

  Future loadData({bool isRefresh = true, int page = 1}) async {
    try {
      debugPrint("loadData: $page");

      final result = await PictureRepositoryImpl()
          .fetchPictureList(page: page, sortType: 1, pageSize: pageSize);
      List<PictureCellModel> data = result;
      if (page == 1) {
        pagingControllers.itemList?.clear();
      }
      if (data.isNotEmpty && data.length == pageSize) {
        List<dynamic> combined = _insertAds(data, page, interval: intervalNum);
        pagingControllers.appendPage(combined, page + 1);
      } else {
        pagingControllers.appendLastPage(data);
      }
    } catch (e) {
      pagingControllers.error = e;
    }
  }

  List<dynamic> _insertAds<T>(List<T> items, int pageKey, {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    var ad = initWeightAdvertisementInfo(AdPlaceNameEnum.PORTRAY_LIST);
    List<dynamic> combined = [];
    int offset = pageKey * pageSize; // 假设每页固定数量
    for (int i = 0; i < items.length; i++) {
      combined.add(items[i]);
      int globalIndex = offset + i;
      if ((globalIndex + 1) % interval == 0) {
        // 每5个普通项后插入广告
        combined.add(ad);
      }
    }
    return combined;
  }
}
