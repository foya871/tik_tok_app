import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/model/video_base_model.dart';

import '../../../../http/api/api.dart';

class UserListVideoController extends GetxController {
  final PagingController<int, VideoBaseModel> pagingController =
      PagingController(firstPageKey: 1);
  final pageSize = 20;
  final int userId;
  UserListVideoController({required this.userId});

  @override
  void onReady() {
    super.onReady();
    pagingController.addPageRequestListener((page) {
      _queryFavoriteDataList(page);
    });
    _queryFavoriteDataList(1);
  }

  /// 用户的视频
  Future<void> _queryFavoriteDataList(int page) async {
    final response = await Api.queryPersonVideoByType(
        page: page, pageSize: pageSize, userId: userId, videoStatus: 2);
    if (response == null) {
      pagingController.appendLastPage([]);
      return;
    }
    if (response.length < pageSize) {
      pagingController.appendLastPage(response);
    } else {
      pagingController.appendPage(response, page + 1);
    }
  }

  @override
  onClose() {
    pagingController.dispose();
    super.onClose();
  }
}
