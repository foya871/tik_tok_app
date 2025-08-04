import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/base_refresh/base_refresh_controller.dart';
import 'package:tik_tok_app/model/game/game_list_model.dart';

import '../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../http/api/api.dart';
import '../../../model/meet/meet_user_list_model.dart';

class MyBuyMeetUserPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, MeetUserListModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getBuyMeetUserList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getBuyMeetUserList();
  }

  //获取购买约炮列表
  Future<IndicatorResult> getBuyMeetUserList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getBuyHookList(page: page, meetType: 1);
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
