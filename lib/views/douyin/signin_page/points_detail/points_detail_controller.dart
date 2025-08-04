import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../http/api/api.dart';
import '../../../../model/signin/points_detail_model.dart';

class PointsDetailController extends GetxController {
  final PagingController<int, PointsDetailModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onReady() {
    pagingController.addPageRequestListener((page) {
      _queryUserList(page);
    });
    _queryUserList(1);
    super.onReady();
  }

  @override
  onClose() {
    pagingController.dispose();
    super.onClose();
  }

  // 积分列表
  Future<void> _queryUserList(int page) async {
    final response = await Api.getCheckinRewardInfo();
    if (response.length < 20) {
      pagingController.appendLastPage(response);
    } else {
      pagingController.appendPage(response, page + 1);
    }
  }
}
