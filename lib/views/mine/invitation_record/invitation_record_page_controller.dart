import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/mine/share_record_model.dart';
import '../../../services/user_service.dart';

class InvitationRecordPageController extends GetxController {
  final userService = Get.find<UserService>();

  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, ShareRecordModel> pagingControllers =
      PagingController(firstPageKey: 1);

  int pageIndex = 1;

  @override
  void onReady() {
    super.onReady();
    getHttpData(isRefresh: true);
  }

  getHttpData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
    }
    Api.getShareRecordList(page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingControllers.refresh();
        } else {
          pagingControllers.appendPage(response, pageIndex);
        }
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }
}
