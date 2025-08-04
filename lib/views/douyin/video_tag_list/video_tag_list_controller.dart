import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/query_model.dart';
import 'package:tik_tok_app/utils/ad_utils.dart';
import 'package:tik_tok_app/utils/enum.dart';

class VideoTagListController extends GetxController {
  final String tagStr;
  VideoTagListController({required this.tagStr});

  final List<String> timeList = [
    '不限',
    '3分钟之内',
    '3~5分钟',
    '5~15分钟',
    '15~30分钟',
    '30~1小时',
    '1小时以上'
  ];
  final List<String> dayList = ['不限', '近7天', '近30天', '近半年', '近一年'];

  final PagingController<int, dynamic> pagingController =
      PagingController(firstPageKey: 1);

  //  3-最新 4-最热 5-最多喜欢
  RxInt loadType = 3.obs;
  final int pageSize = 20;
  final adPlace = AdPlaceNameEnum.VIDEO_WIDGET;

  int adInterval = AdUtils.interval(AdPlaceNameEnum.VIDEO_WIDGET);

  RxInt createdType = 0.obs;
  RxInt playTimeType = 0.obs;

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      fetchPage(pageKey);
    });
  }

  confirmAction() {
    pagingController.refresh();
  }

  changeLoadType(int type) {
    loadType.value = type;
    pagingController.refresh();
  }

  Future<void> fetchPage(int pageKey) async {
    QueryModel query = QueryModel(
      playTimeType: playTimeType.value,
      createdType: createdType.value,
      tagTitles: tagStr,
    );
    final data = await Api.getVideoList(
        page: pageKey,
        pageSize: pageSize,
        loadType: loadType.value,
        queryModel: query);
    if (data.isNotEmpty && data.length == pageSize) {
      List<dynamic> combined = _insertAds(data, pageKey, interval: adInterval);
      pagingController.appendPage(combined, pageKey + 1);
    } else {
      pagingController.appendLastPage(data);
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
