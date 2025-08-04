part of 'api.dart';

extension ApiChat on _Api {
  ///发送私聊消息
  Future<bool> sendPrivateChatMessage(
      {String? content, List<String>? imgs, required int toUserId}) async {
    try {
      await httpInstance.post(url: "privateChat/send", body: {
        "toUserId": toUserId == 0 ? null : toUserId,
        "imgs": imgs,
        "content": content,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  ///获取私聊消息列表
  Future<PrivateChatmessageListModel?> getPrivateChatMessage(
      {int? lastId, int? toUserId}) async {
    try {
      final resp = await httpInstance.get(
        url: "privateChat/messageList",
        queryMap: {
          "lastId": lastId == 0 ? null : lastId,
          "pageSize": 20,
          "toUserId": toUserId,
        },
        complete: PrivateChatmessageListModel.fromJson,
        requestEntireModel: true,
      );
      if (resp != null) {
        return resp;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<bool> messageFollowAttention({
    required int toUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = "bloggerAttention/attention/cancel";
      } else {
        apiUrl = "bloggerAttention/attention";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'toUserId': toUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 聊天室列表
  /// type: 1-人气 2-最新 3-我加入的 4-我创建的
  Future<List<ChitChatListModel>> fetchGroupChatList(
      int type, int page, int pageSize) async {
    try {
      final result = await httpInstance.get(
        url: 'chatRoom/list',
        queryMap: {
          'type': type,
          'page': page,
          'pageSize': pageSize,
        },
        complete: ChitChatListModel.fromJson,
      );
      return result;
    } catch (e) {
      return [];
    }
  }

  Future<bool> createGroupChat(String roomLogo, String roomName) async {
    try {
      await httpInstance.post(
        url: 'chatRoom/create',
        body: {
          'roomLogo': roomLogo,
          'roomName': roomName,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<GroupChatMessageModel>> fetchGroupChatMessageList(
    int roomId,
    int lastId,
    bool? topMessage,
    int pageSize,
  ) async {
    try {
      final resp = await httpInstance.get(
        url: "chatMessage/list",
        queryMap: {
          "roomId": roomId,
          "lastId": lastId,
          "topMessage": topMessage,
          "pageSize": pageSize,
        },
        complete: GroupChatMessageModel.fromMap,
      );
      return resp;
    } catch (e) {
      return [];
    }
  }

  Future<bool> chatMessageSend(Map<String, dynamic>? query) async {
    try {
      await httpInstance.post(
        url: "chatMessage/send",
        body: query,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<Quote?> receiveRedEnvelope(int quoteMsgId, int roomId) async {
    try {
      final resp = await httpInstance.post(
          url: "chatMessage/receiveRedEnvelope",
          body: {
            "quoteMsgId": quoteMsgId,
            "roomId": roomId,
          },
          complete: Quote.fromMap);
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> groupChatDisband(int roomId) async {
    try {
      await httpInstance.post(
        url: "chatRoom/disband",
        body: {
          "roomId": roomId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> groupChatExit(int roomId) async {
    try {
      await httpInstance.post(
        url: "chatRoom/exit",
        body: {
          "roomId": roomId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> userIsJoinGroupChat(int roomId) async {
    try {
      final result = await httpInstance.get(
        url: "chatRoom/isJoin",
        queryMap: {
          "roomId": roomId,
        },
        complete: (json) => json,
      );
      return result["data"] == true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> userJoinGroupChat(int roomId) async {
    try {
      await httpInstance.post(
        url: "chatRoom/join",
        body: {
          "roomId": roomId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<RedEnvelopesRecordModel>?> fetchRedEnvelopesRecord(
    int page,
    int pageSize,
  ) async {
    try {
      final resp = await httpInstance.get(
          url: "chatMessage/getReceiveRecord",
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: RedEnvelopesRecordModel.fromMap);
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<GroupChatAnnouncementModel?> fetchGroupChatAnnouncement() async {
    try {
      final resp = await httpInstance.get(
        url: "/api/chatRoom/ann/List",
        queryMap: {},
        complete: GroupChatMessageModel.fromMap,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
