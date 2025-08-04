import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/base_refresh/base_refresh_controller.dart';
import 'package:tik_tok_app/model/connotation_model.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/api/api.dart';

/// 我的-记录-内涵图
class WacthRecordConnotationController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, ConnotationModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getRecordConnotationList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getRecordConnotationList();
  }

  Future<IndicatorResult> getRecordConnotationList(
      {bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.getRecordConnotationList(
        page: page,
        pageSize: 20,
      );

      pagingControllers.appendLastPage([
        ConnotationModel(),
        ConnotationModel(),
        ConnotationModel(),
        ConnotationModel()
      ]);
      return IndicatorResult.success;
      if (response!.isNotEmpty) {
        pagingControllers.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
