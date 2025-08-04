import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../services/user_service.dart';

class CommentModel {
  int beUserId;
  String beUserName;
  int commentId;
  String content;
  String createdAt;
  int fakeLikes;
  bool isLike;
  String logo;
  String nickName;
  int parentId;
  int replyNum;
  int type; //评论类型(1-发表评论,2-回复评论
  int userId;
  int videoId;

  CommentModel.empty() : this.fromJson({});

  bool get isFake => commentId < 0;
  bool get hasParent => parentId == 0;

  static CommentModel makeFake(
    int videoId, {
    required String content,
    CommentModel? parent,
    CommentModel? child,
  }) {
    if (parent == null) {
      return makeFakeAfterReplyVideo(videoId, content: content);
    } else {
      if (child == null) {
        return makeFakeAfterReplyParent(
          videoId,
          parent: parent,
          content: content,
        );
      } else {
        return makeFakeAfterReplyChild(
          videoId,
          parent: parent,
          child: child,
          content: content,
        );
      }
    }
  }

  // 回复视频
  static CommentModel makeFakeAfterReplyVideo(int videoId,
      {required String content}) {
    final fake = CommentModel.empty();
    final user = Get.find<UserService>().user;
    final now = DateTime.now();
    fake.commentId = -1 * now.millisecondsSinceEpoch;
    fake.content = content;
    fake.createdAt = now.toString();
    fake.logo = user.logo ?? '';
    fake.nickName = user.nickName ?? '';
    fake.type = 1;
    fake.userId = user.userId ?? 0;
    fake.videoId = videoId;
    return fake;
  }

  // 回复主评论
  static CommentModel makeFakeAfterReplyParent(int videoId,
      {required CommentModel parent, required String content}) {
    final fake = makeFakeAfterReplyVideo(videoId, content: content);
    fake.beUserId = parent.userId;
    fake.beUserName = parent.nickName;
    fake.parentId = parent.commentId;
    fake.type = 2;

    parent.replyNum++;
    return fake;
  }

  // 回复子评论
  static CommentModel makeFakeAfterReplyChild(int videoId,
      {required CommentModel parent,
      required CommentModel child,
      required String content}) {
    final fake = makeFakeAfterReplyParent(
      videoId,
      parent: parent,
      content: content,
    );
    fake.beUserId = child.userId;
    fake.beUserName = child.nickName;

    child.replyNum++; // ?? 貌似没用!
    return fake;
  }

  CommentModel.fromJson(Map<String, dynamic> json)
      : beUserId = json.asInt('beUserId'),
        beUserName = json.asString('beUserName'),
        commentId = json.asInt('commentId'),
        content = json.asString('content'),
        createdAt = json.asString('createdAt'),
        fakeLikes = json.asInt('fakeLikes'),
        isLike = json.asBool('isLike'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        parentId = json.asInt('parentId'),
        replyNum = json.asInt('replyNum'),
        type = json.asInt('type'),
        userId = json.asInt('userId'),
        videoId = json.asInt('videoId');
  static toBean(Map<String, dynamic> json) => CommentModel.fromJson(json);
}
