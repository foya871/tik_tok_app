import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/base_refresh/base_refresh_controller.dart';
import 'package:tik_tok_app/model/video_base_model.dart';

import '../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../http/api/api.dart';
import '../../../services/user_service.dart';

class MyWorksVideoPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, VideoBaseModel> pagingController =
      PagingController(firstPageKey: 1);
  final userService = Get.find<UserService>();
  int videoStatus = 2; //1-审核中 2-审核通过 3-审核失败或不通过 4-下架"

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getMyWorksVideo(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getMyWorksVideo();
  }

  //获取我的帖子收藏
  Future<IndicatorResult> getMyWorksVideo({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getWorksVideoList(
          page: page,
          userId: userService.user.userId ?? 0,
          videoStatus: videoStatus);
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

  getStatus(int status, VideoBaseModel model) {
    return status == 3 ? '审核失败原因：${model.notPass}' : model.title;
  }
}
