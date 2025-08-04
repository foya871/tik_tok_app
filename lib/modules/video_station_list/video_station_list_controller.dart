import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/video_station_cell_model/video_station_cell_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class VideoStationListController extends GetxController {
  static int firstPageKey = 1;

  final pageSize = 10;

  final easyRefreshController = EasyRefreshController();

  final pagingController =
      PagingController<int, VideoStationCellModel>(firstPageKey: firstPageKey);

  Future<void> fetchVideoStationList(int pageKey) async {
    debugPrint("fetchVideoStationList: $pageKey");

    try {
      final response = await httpInstance.get(
        url: "av/station/getAvStationIndex",
        complete: VideoStationCellModel.fromJson,
        queryMap: {
          "page": pageKey,
          "pageSize": pageSize,
        },
      );

      if (response == null || response.isEmpty) {
        return;
      }

      if (response.length == pageSize) {
        pagingController.appendPage(response, pageKey + 1);
      } else {
        pagingController.appendLastPage(response);
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      // force: true
    }
  }

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener(fetchVideoStationList);
  }
}
