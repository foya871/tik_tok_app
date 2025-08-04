import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/gold_coin_exchanged_cell_model/gold_coin_exchanged_cell_model.dart';

class GoldCoinExchangeBillController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();

  PagingController<int, GoldCoinExchangedCellModel> pagingController =
      PagingController<int, GoldCoinExchangedCellModel>(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      fetchPage(pageKey);
    });
  }

  Future<void> fetchPage(int pageKey) async {
    try {
      List<GoldCoinExchangedCellModel> result = await httpInstance.get(
          url: "goodsCard/buyRecord",
          queryMap: {
            "page": pageKey,
            "pageSize": 30,
          },
          complete: GoldCoinExchangedCellModel.fromJson);

      if (result.isNotEmpty) {
        pagingController.appendPage(result, pageKey + 1);
      } else {
        pagingController.appendLastPage([]);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
