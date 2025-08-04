import 'dart:async';

import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/model/community/community_model.dart';

import '../../../../http/api/api.dart';

class UserListDynamicController extends GetxController {
  final PagingController<int, CommunityModel> pagingController =
      PagingController(firstPageKey: 1);
  final pageSize = 20;
  final int userId;
  UserListDynamicController({required this.userId});

  StreamSubscription? subscription;

  @override
  void onReady() {
    super.onReady();
    pagingController.addPageRequestListener((page) {
      _queryDynamicDataList(page);
    });
    _queryDynamicDataList(1);
    subscription = EventBusInst.listen<FollowEvent>((event) {
      if (event.toUserId == userId) {
        pagingController.itemList
            ?.forEach((e) => e.isAttention = event.isAttention);
        update();
      }
    });
  }

  /// 用户的动态
  Future<void> _queryDynamicDataList(int page) async {
    final response = await Api.getPersonDynamicList(
        page: page, pageSize: pageSize, userId: userId, status: 2);
    if (response == null) {
      pagingController.appendLastPage([]);
      return;
    }
    // return pagingController.appendLastPage([]);
    if (response.length < pageSize) {
      pagingController.appendLastPage(response);
    } else {
      pagingController.appendPage(response, page + 1);
    }
  }

  @override
  onClose() {
    pagingController.dispose();
    subscription?.cancel();
    super.onClose();
  }
}
