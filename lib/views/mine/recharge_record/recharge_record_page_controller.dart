import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/tran_cell_model/tran_cell_model.dart';

class RechargeRecordPageController extends GetxController {
  int type = 2;

  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, TranCellModel> pagingControllers =
      PagingController(firstPageKey: 1);

  int pageIndex = 1;

  @override
  void onInit() {
    type = Get.arguments['type'] ?? 2;
    super.onInit();
  }

  @override
  onReady() {
    super.onReady();
    geRechargeRecordList(isRefresh: true);
  }

  geRechargeRecordList({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
    }
    Api.geRechargeRecordList(tranType: type, page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingControllers.refresh();
        }
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }
}
