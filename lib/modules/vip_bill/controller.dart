import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/rech_cell_model/rech_cell_model.dart';

class VipBillController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();

  final PagingController<int, RechCellModel> pagingController =
      PagingController<int, RechCellModel>(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      fetchPage(pageKey);
    });
  }

  @override
  void onClose() {
    pagingController.dispose();
    super.onClose();
  }

  Future<void> fetchPage(int pageKey) async {
    try {
      final result = await httpInstance.get(
          url: "rech/list",
          queryMap: {
            "page": pageKey,
            "pageSize": 10,
            "rechType": 2,
          },
          complete: RechCellModel.fromJson);
      if (result.isNotEmpty) {
        pagingController.appendPage(result, pageKey + 1);
      } else {
        pagingController.appendLastPage(result);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
