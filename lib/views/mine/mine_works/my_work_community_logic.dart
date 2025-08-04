import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/base_refresh/base_refresh_controller.dart';

import '../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_model.dart';
import '../../../services/user_service.dart';

class MyWorksCommunityPageLogic extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, CommunityModel> pagingController =
      PagingController(firstPageKey: 1);
  final userService = Get.find<UserService>();
  final int status; //1-审核中 2-审核通过 3-审核失败或不通过 4-下架"

  MyWorksCommunityPageLogic({required this.status});

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getMyWorksCommunity(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getMyWorksCommunity();
  }

  //获取我的帖子收藏
  Future<IndicatorResult> getMyWorksCommunity({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getWorksCommunityList(
          page: page, userId: userService.user.userId ?? 0, status: status);
      if (response.isNotEmpty) {
        pagingController.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingController.refresh();
          pagingController.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingController.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
