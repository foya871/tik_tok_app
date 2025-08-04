import 'dart:async';
import 'dart:typed_data';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/components/image_picker/easy_image_picker.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/chat/group_chat_announcement_model.dart';
import 'package:tik_tok_app/model/chat/group_chat_message_model.dart';
import 'package:tik_tok_app/model/chat/sending_message_model.dart';
import 'package:tik_tok_app/model/image_upload_resp_model.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/loading_dialog.dart';
import 'package:tik_tok_app/utils/logger.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';
import 'package:tik_tok_app/views/my_group_chat/my_group_chat_controller.dart';

class GroupChatController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final refreshController = EasyRefreshController();
  late int roomId;
  late String roomName;
  late int groupOwnerId;

  final Rx<GroupChatAnnouncementModel?> announcement = Rx(null);
  // final Rx<GroupChatMessageModel?> topMessage = Rx(null);
  final messages = <String, List<GroupChatMessageModel>>{}.obs;
  final inputController = TextEditingController();
  var sendingMessage = SendingMessageModel();
  final ValueNotifier<bool> showTextSend = ValueNotifier(false);
  final FocusNode textInputFocusNode = FocusNode();
  final isJoin = false.obs;
  final isOwner = false.obs;

  Timer? _pollingTimer;
  bool _isFetching = false;

  @override
  void onInit() async {
    super.onInit();
    roomId = Get.arguments["roomId"];
    roomName = Get.arguments["roomName"];
    groupOwnerId = Get.arguments["groupOwnerId"];

    final UserService userService = Get.find();
    isOwner.value = userService.user.userId == groupOwnerId;
    sendingMessage.roomId = roomId;
    fetchUserIsJoin();
    _startPolling();
    await fetchMessageList();
    scrollToBottom();
  }

  fetchAnnouncement() async {
    announcement.value = await Api.fetchGroupChatAnnouncement();
  }

  void _startPolling() {
    _pollingTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      // fetchTopMessageList();
      if (!_isFetching) _safeFetch();
    });
  }

  void _safeFetch() async {
    try {
      _isFetching = true;
      await fetchMessageList();
    } catch (e) {
      logger.e('轮询请求失败: $e');
    } finally {
      _isFetching = false;
    }
  }

  // fetchTopMessageList() async {
  //   final resp = await Api.fetchGroupChatMessageList(roomId, 0, true, 1);
  //   if (resp.isNotEmpty) {
  //     topMessage.value = resp.first;
  //   }
  // }

  fetchMessageList() async {
    final resp = await Api.fetchGroupChatMessageList(roomId, 0, false, 10);
    _mergeMessages(resp);
  }

  loadMoreMessageList() async {
    final lastMsgId = messages[messages.keys.first]?.first.msgId;
    if (lastMsgId == null) {
      return;
    }
    final resp =
        await Api.fetchGroupChatMessageList(roomId, lastMsgId, false, 10);
    _mergeMessages(resp);
  }

  void _mergeMessages(List<GroupChatMessageModel> newMessages) {
    final existingIds = messages.values
        .expand((list) => list)
        .map((m) => m.msgId)
        .whereType<int>()
        .toSet();

    final filtered = newMessages
        .where((m) => m.msgId != null && !existingIds.contains(m.msgId))
        .toList();

    if (filtered.isEmpty) return;

    final mergedList = [...messages.values.expand((list) => list), ...filtered]
      ..sort(
          (a, b) => _parseDate(a.createdAt).compareTo(_parseDate(b.createdAt)));

    final mergedMap = _groupAndSortMessages(mergedList);
    messages.assignAll(mergedMap);
  }

  Map<String, List<GroupChatMessageModel>> _groupAndSortMessages(
      List<GroupChatMessageModel> messages) {
    final Map<String, List<GroupChatMessageModel>> result = {};

    for (final message in messages) {
      final formattedDate = _formatDate(message.createdAt);
      result.putIfAbsent(formattedDate, () => []).add(message);
    }

    // 保证日期键的顺序
    final sortedKeys = result.keys.toList()
      ..sort((a, b) => _parseDateFromKey(a).compareTo(_parseDateFromKey(b)));

    return Map.fromEntries(
        sortedKeys.map((key) => MapEntry(key, result[key]!)));
  }

  sendRedEnvelopes(String num, String goldNum) {
    final numInt = int.tryParse(num);
    final goldNumInt = int.tryParse(goldNum);
    if (numInt == null || goldNumInt == null) {
      return;
    }

    sendingMessage.msgType = 3;
    sendingMessage.awardNum = goldNumInt;
    sendingMessage.redEnvelopeNum = numInt;
    sendingMessage.redEnvelopeType = 1;
    networkForSendMessage();
  }

  sendPictureMesage() async {
    final url = await uploadImg();
    if (url == null) {
      return;
    }
    sendingMessage.msgType = 2;
    sendingMessage.imgs = [url];
    networkForSendMessage();
  }

  sendFailedMesage(GroupChatMessageModel failedMessage) async {
    sendingMessage = createFailedSendingMessage(failedMessage);
    final result = await networkForSendMessage();
    if (result) {
      if (sendingMessage.msgId == null) {
        return;
      }
      removeMessageById(sendingMessage.msgId!);
    }
  }

  sendTextMesage() async {
    if (inputController.text.isEmpty) {
      textInputFocusNode.unfocus();
      showTextSend.value = false;
      return;
    }
    sendingMessage.content = inputController.text;
    sendingMessage.msgType = 1;
    final result = await networkForSendMessage();
    if (result) {
      textInputFocusNode.unfocus();
      showTextSend.value = false;
    } else {
      final failedMessage = createTempMessage(sendingMessage);
      _mergeMessages([failedMessage]);
    }
  }

  Future<bool> networkForSendMessage() async {
    final query = sendingMessage.toMap();
    final result = await Api.chatMessageSend(query);

    if (result) {
      fetchMessageList();
    } else {
      if (sendingMessage.msgId == null) {
        //已经失败的消息不重复添加
        final failedMessage = createTempMessage(sendingMessage);
        _mergeMessages([failedMessage]);
      }
    }
    return result;
  }

  GroupChatMessageModel createTempMessage(SendingMessageModel sendingMessage) {
    final UserService userService = Get.find();
    return GroupChatMessageModel(
      msgId: DateTime.now().millisecondsSinceEpoch,
      msgType: sendingMessage.msgType,
      createdAt: DateTime.now().toIso8601String(),
      sendUserId: userService.user.userId,
      sendingStatus: MessageSendingStatus.failed,
      sendNickName: userService.user.nickName,
      content: sendingMessage.content,
      imgs: sendingMessage.imgs,
      awardNum: sendingMessage.awardNum,
      redEnvelopeNum: sendingMessage.redEnvelopeNum,
      redEnvelopeType: sendingMessage.redEnvelopeType,
    );
  }

  SendingMessageModel createFailedSendingMessage(
      GroupChatMessageModel failedMessage) {
    return SendingMessageModel(
      roomId: roomId,
      msgId: failedMessage.msgId,
      msgType: sendingMessage.msgType,
      content: sendingMessage.content,
      imgs: sendingMessage.imgs,
      awardNum: sendingMessage.awardNum,
      redEnvelopeNum: sendingMessage.redEnvelopeNum,
      redEnvelopeType: sendingMessage.redEnvelopeType,
    );
  }

  void removeMessageById(int msgId) {
    final newMap = <String, List<GroupChatMessageModel>>{};

    messages.forEach((date, list) {
      final filteredList = list.where((msg) => msg.msgId != msgId).toList();
      // 保留非空列表
      if (filteredList.isNotEmpty) {
        newMap[date] = filteredList;
      }
    });
    // 触发响应式更新
    messages.value = newMap;
  }

  fetchUserIsJoin() async {
    final result = await Api.userIsJoinGroupChat(roomId);
    isJoin.value = result;
  }

  networkForUserJoin() async {
    final result = await Api.userJoinGroupChat(roomId);
    if (result == true) {
      isJoin.value = true;
      EasyToast.show("加入成功");
      refreshGroupStatus();
    }
  }

  Future<Quote?> networkForReceiveRedEnvelope(int quoteMsgId) async {
    final quote = await Api.receiveRedEnvelope(quoteMsgId, roomId);
    return quote;
  }

  DateTime _parseDateFromKey(String key) {
    try {
      final regex = RegExp(r'(\d{2})月(\d{2})日');
      final match = regex.firstMatch(key);
      if (match != null) {
        final month = int.parse(match.group(1)!);
        final day = int.parse(match.group(2)!);
        return DateTime(DateTime.now().year, month, day);
      }
      return DateTime.now();
    } catch (_) {
      return DateTime.now();
    }
  }

  networkForGroupChatDisband() async {
    final result = await Api.groupChatDisband(roomId);
    if (result) {
      refreshGroupStatus();
      Get.back();
    }
  }

  networkForGroupChatExit() async {
    final result = await Api.groupChatExit(roomId);
    if (result) {
      refreshGroupStatus();

      Get.back();
    }
  }

  refreshGroupStatus() {
    final MyGroupChatController? controller =
        Get.isRegistered<MyGroupChatController>()
            ? Get.find<MyGroupChatController>()
            : null;
    if (controller != null) {
      controller.fetchGroupChatList(isRefresh: true, type: 3);
    }

    final CommunityPageController? communityPageController =
        Get.isRegistered<CommunityPageController>()
            ? Get.find<CommunityPageController>()
            : null;
    if (communityPageController != null) {
      communityPageController.getChatRoomList();
    }
  }

  DateTime _parseDate(String? date) {
    try {
      return date != null ? DateTime.parse(date) : DateTime.now();
    } catch (_) {
      return DateTime.now();
    }
  }

  String _formatDate(String? date) {
    try {
      return Utils.dateFmt(date ?? "", ["mm", "月", "dd", "日"]);
    } catch (_) {
      return "未知日期";
    }
  }

  Future<String?> uploadImg() async {
    final imageFile = await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      return postUploadImg(bytes);
    }
    return null;
  }

  Future<String?> postUploadImg(Uint8List bytes) async {
    showCustomDialog(Get.context!, "正在上传中,请稍候..");
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      closeDialog(Get.context!);
      EasyToast.show('上传成功');
      return resp?.fileName;
    } catch (_) {
      closeDialog(Get.context!);
      EasyToast.show('上传失败');
      return null;
    }
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.jumpTo(scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void onClose() {
    _pollingTimer?.cancel();
    inputController.dispose();
    textInputFocusNode.dispose();
    super.onClose();
  }
}
