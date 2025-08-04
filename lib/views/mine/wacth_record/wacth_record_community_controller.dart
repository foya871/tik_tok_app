import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/base_refresh/base_refresh_controller.dart';
import 'package:tik_tok_app/model/community/community_model.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/api/api.dart';

class WacthRecordCommunityController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, CommunityModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getBuyCommunityList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getBuyCommunityList();
  }

  Future<IndicatorResult> getBuyCommunityList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.getRecordCommunityList(
        page: page,
        pageSize: 20,
      );
      Get.log("=========+>");

      pagingControllers.appendLastPage([
        CommunityModel(),
        CommunityModel(),
        CommunityModel(),
        CommunityModel()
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
