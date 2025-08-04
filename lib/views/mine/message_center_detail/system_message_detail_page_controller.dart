import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';

import '../../../model/announcement/announcement.dart';

class SystemMessageDetailPageController extends GetxController {
  final EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, AnnouncementModel> pagingControllers =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;
  RxString title = "评价".obs;
  @override
  onInit() {
    super.onInit();
    int type = int.tryParse("${Get.arguments["title"]}") ?? 0;

    title.value = type == 1 ? "评价" : "消息通知";
    update();
  }

  ///获取系统消息
  getSystemMessage({required bool isRefresh}) {
    Api.fetchAnnouncement(type: 2, page: pageIndex).then((value) {
      if (value != null && value.isNotEmpty) {
        if (isRefresh) {
          pagingControllers.refresh();
        }
        pagingControllers.appendPage(value, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }
}
