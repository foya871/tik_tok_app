import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/blogger/recommend_blogger_model.dart';

import '../../../model/query_model.dart';
import '../../../utils/ad_utils.dart';
import '../../../utils/enum.dart';
import '../short_video_player/short_video_player_page_controller.dart';

class FocusPageController extends GetxController {
  final RxList<RecommendBloggerModel> focusItems =
      <RecommendBloggerModel>[].obs;
  final RxList<RecommendBloggerModel> recommendItems =
      <RecommendBloggerModel>[].obs;
  final pageSize = 10;
  int adInterval = AdUtils.interval(AdPlaceNameEnum.VIDEO_WIDGET);

  /// 关注刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();

  /// 长视频分页控制器
  final PagingController<int, dynamic> pagingController =
      PagingController(firstPageKey: 1);
  @override
  void onInit() {
    super.onInit();
    getFocusItems();
  }

  getFocusItems() async {
    var result = await Api.getFocusBloggerItems();
    if (result != null && result.isNotEmpty) {
      focusItems.value = result;
      // queryInfodata(1);
    } else {
      focusItems.clear();
      var result = await Api.getRecommendBloggerItems();
      if (result != null) {
        recommendItems.value = result;
      }
    }
    update();
  }

  Future<void> queryInfodata(int pageKey) async {
    try {
      final data = await Api.getVideoList(
          page: pageKey,
          pageSize: pageSize,
          loadType: 2,
          cityName: "",
          queryModel: QueryModel());
      if (data.isNotEmpty && data.length == pageSize) {
        List<dynamic> combined =
            _insertAds(data, pageKey, interval: adInterval);
        pagingController.appendPage(combined, pageKey + 1);
      } else {
        pagingController.appendLastPage(data);
      }
    } catch (e) {
      pagingController.error = e;
    }
  }

  List<dynamic> _insertAds<T>(List<T> items, int pageKey, {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    List<dynamic> combined = [];
    int offset = pageKey * 10; // 假设每页固定数量
    for (int i = 0; i < items.length; i++) {
      combined.add(items[i]);
      int globalIndex = offset + i;
      if ((globalIndex + 1) % interval == 0) {
        // 每5个普通项后插入广告
        combined.add(InsertAdPlaceHolderModel(adPlace));
      }
    }
    return combined;
  }
}
