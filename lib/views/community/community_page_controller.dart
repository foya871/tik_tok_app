import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/announcement/announcement.dart';
import 'package:tik_tok_app/model/comment/comment_send_model.dart';
import 'package:tik_tok_app/model/community/community_topic_model.dart';
import 'package:tik_tok_app/model/search/chit_chat_list_model.dart';
import 'package:tik_tok_app/views/community/widget/debouncer.dart';

class CommunityPageController extends GetxController
    with GetTickerProviderStateMixin {
  var selectedIndex = 0.obs;
  final RxInt tabIndex = 1.obs;
  late TabController tabController = TabController(length: 5, vsync: this);
  late TabController recommendTabController =
      TabController(length: 4, vsync: this);
  late TabController chatTabController = TabController(length: 2, vsync: this);

  var announcement = AnnouncementModel.fromJson({}).obs;
  var topics = <CommunityTopicModel>[].obs;

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('写下你的评论…');
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;

  var chatRooms = <ChitChatListModel>[].obs;
  final debounceClick = Debouncer(milliseconds: 1000);

  // 刷新状态
  final refreshList = false.obs;
  final currentDataType = 0.obs;
  final currentLoadType = 0.obs;
  final _isRefreshing = false.obs;

  @override
  void onInit() {
    super.onInit();
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        selectedIndex.value = tabController.index;
      }
    });

    recommendTabController.addListener(() {
      tabIndex.value = recommendTabController.index;
    });
    recommendTabController.index = tabIndex.value;

    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onReady() {
    getAnnouncement();
    getHotTopic();
    getChatRoomList();
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    recommendTabController.removeListener(() {});
    recommendTabController.dispose();
    chatTabController.dispose();
    commTextController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  Future getAnnouncement() async {
    final result = await Api.getAnnouncement();

    if (result != null) {
      announcement.value = result;
    }
  }

  Future getHotTopic() async {
    final result = await Api.getHotTopic();

    if (result != null) {
      topics.value = result;
    }
  }

  Future handleComment(int dynamicId) async {
    params.value.dynamicId = dynamicId;
    params.value.content = commTextController.text;
    if (params.value.content!.isEmpty) {
      EasyToast.show('评论内容不能为空');
      return;
    }

    debounceClick.run(() async {
      final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.communitySaveComment(model: params.value);
        },
      );

      if (result) {
        params.value = CommentSendModel.fromJson({
          'parentId': 0,
          'topId': 0,
        });
        EasyToast.show('评论成功');
      }
      commTextController.text = '';
      focusNode.unfocus();
    });
  }

  Future getChatRoomList() async {
    final result = await Api.getChatRoomList(type: 3, page: 1, pageSize: 10);

    if (result != null) {
      chatRooms.value = result;
    }
  }

  // 刷新当前列表
  void refreshCurrentList(int dataType, int loadType) {
    if (_isRefreshing.value) return;
    _isRefreshing.value = true;

    currentDataType.value = dataType;
    currentLoadType.value = loadType;
    refreshList.value = true;

    // 重置刷新状态
    Future.delayed(const Duration(milliseconds: 500), () {
      _isRefreshing.value = false;
    });
  }
}
