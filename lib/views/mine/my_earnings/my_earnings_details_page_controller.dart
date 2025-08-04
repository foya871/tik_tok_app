import 'package:tik_tok_app/http/api/api.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../model/mine/earings_detaills_model.dart';

class MyEarningsDetailsPageController extends GetxController {
  int tabIndex = Get.arguments['tabIndex'];
  int id = Get.arguments['id'];
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, EaringsDetaillsModel> pagingControllers =
      PagingController(firstPageKey: 1);
  DateTime? selectedDate;

  int pageIndex = 1;

  getHttpDat({required bool isRefresh}) {
    if (tabIndex == 0) {
      getVideoEarningsData(isRefresh: isRefresh);
    } else if (tabIndex == 1) {
      getCollectionEarningsData(isRefresh: isRefresh);
    } else if (tabIndex == 2) {
      getDynamicEarningsData(isRefresh: isRefresh);
    }
  }

  getVideoEarningsData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    final response = await Api.getVideoEarningsData(
      videoId: id,
      page: pageIndex,
      date: selectedDate,
    );

    if (response.isNotEmpty) {
      pagingControllers.appendPage(
          response, pagingControllers.nextPageKey! + 1);
      pageIndex++;
    } else {
      pagingControllers.appendLastPage(response);
    }
  }

  ///合集
  getCollectionEarningsData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    final response = await Api.getCollectionEarningsData(
      choiceId: id,
      page: pageIndex,
      date: selectedDate,
    );
    if (response.isNotEmpty) {
      pagingControllers.appendPage(
          response, pagingControllers.nextPageKey! + 1);
      pageIndex++;
    } else {
      pagingControllers.appendLastPage(response);
    }
  }

  getDynamicEarningsData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    final response = await Api.getDynamicEarningsData(
      dynamicId: id,
      page: pageIndex,
      date: selectedDate,
    );
    if (response.isNotEmpty) {
      pagingControllers.appendPage(
          response, pagingControllers.nextPageKey! + 1);
      pageIndex++;
    } else {
      pagingControllers.appendLastPage(response);
    }
  }
}
