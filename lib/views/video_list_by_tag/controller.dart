import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/utils/ad_utils.dart';
import 'package:tik_tok_app/utils/enum.dart';

class VideoListByTagController extends GetxController {
  final tagTitle = "".obs;
  late final bool isShort;
  final sortType = (sortTypes[0]["value"] as int).obs;

  AdPlaceEnum place = AdPlaceNameEnum.VIDEO_LIST_INSERT;

  final interval = AdUtils.interval(AdPlaceNameEnum.VIDEO_LIST_INSERT);

  final pagingController = PagingController<int, dynamic>(firstPageKey: 1);

  final easyRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  static const sortTypes = [
    {"title": "最新", "value": 1},
    {"title": "最热", "value": 2},
  ];

  @override
  void onInit() {
    super.onInit();
    tagTitle.value = Get.arguments['tagTitle'];
    isShort = Get.arguments['isShort'] ?? false;
    pagingController.addPageRequestListener((pageKey) {
      pagingControllerListener(pageKey);
    });
  }

  Future<void> pagingControllerListener(int pageKey) async {
    // debugPrint('pagingControllerListener=>>>>>>>>>$interval');
    final data = await Api.fetchVideoListByTagTitle(
      tagTitle: tagTitle.value,
      sortType: sortType.value,
      page: pageKey,
      videoMark: isShort ? 2 : null,
    );
    if (data == null) {
      pagingController.error = '';
    } else {
      if (data.isNotEmpty && data.length == 10) {
        List<dynamic> combined = _insertAds(data, pageKey);
        pagingController.appendPage(combined, pageKey + 1);
      } else {
        pagingController.appendLastPage(data);
      }
    }
  }

  List<dynamic> _insertAds(List<VideoBaseModel> items, int pageKey) {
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
        combined.add(null);
      }
    }
    return combined;
  }

  void onSortTypeChange(int value) {
    sortType.value = value;
    pagingController.refresh();
  }
}
