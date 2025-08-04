import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
// import 'package:tik_tok_app/utils/ad_utils.dart';
// import 'package:tik_tok_app/utils/enum.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class VideoStationMoreController extends GetxController {
  static int firstPageKey = 1;
  static int pageSize = 10;

  final int stationId;

  final int stationVideoMark;

  var stationId1 = 0.obs;

  VideoStationMoreController(
      {required this.stationId, required this.stationVideoMark});

  final stationName = ''.obs;

  final easyRefreshController = EasyRefreshController();

  final pagingController =
      PagingController<int, VideoBaseModel>(firstPageKey: firstPageKey);

  //   AdPlaceEnum place = AdPlaceNameEnum.VIDEO_LIST_INSERT;

  // final interval = AdUtils.interval(AdPlaceNameEnum.VIDEO_LIST_INSERT);

  Future<void> fetchVideoList(int pageKey) async {
    try {
      final response = await httpInstance.get(
        url: "av/station/getStationMore",
        complete: VideoBaseModel.fromJson,
        queryMap: {
          "stationId": stationId,
          "page": pageKey,
          "pageSize": pageSize,
        },
      );

      if (response.isEmpty) {
        return;
      }

      if (response.length == pageSize) {
        pagingController.appendPage(response, pageKey + 1);
      } else {
        pagingController.appendLastPage(response);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  //   List<dynamic> _insertAds(List<VideoBaseModel> items, int pageKey) {
  //   if (interval == 0) {
  //     return items;
  //   }
  //   List<dynamic> combined = [];
  //   int offset = pageKey * 10; // 假设每页固定数量
  //   for (int i = 0; i < items.length; i++) {
  //     combined.add(items[i]);
  //     int globalIndex = offset + i;
  //     if ((globalIndex + 1) % interval == 0) {
  //       // 每5个普通项后插入广告
  //       combined.add(null);
  //     }
  //   }
  //   return combined;
  // }

  @override
  void onInit() {
    super.onInit();
    stationId1.value = stationId;
    stationName.value = Get.parameters['stationName'] ?? '';
    pagingController.addPageRequestListener(fetchVideoList);
  }
}
