import 'package:json2dart_safe/json2dart.dart';

import 'be_user.dart';
import 'creator.dart';

class VideoCommentCellModel {
  BeUser? beUser;
  int? commentId;
  String? content;
  String? createdAt;
  Creator? creator;
  int? fakeLikes;
  bool? feature;
  String? id;
  String? img;
  bool? isLike;
  bool? jump;
  int? jumpType;
  String? jumpUrl;
  bool? officialComment;
  int? parentId;
  int? replyNum;
  int? type;
  int? videoId;

  VideoCommentCellModel({
    this.beUser,
    this.commentId,
    this.content,
    this.createdAt,
    this.creator,
    this.fakeLikes,
    this.feature,
    this.id,
    this.img,
    this.isLike,
    this.jump,
    this.jumpType,
    this.jumpUrl,
    this.officialComment,
    this.parentId,
    this.replyNum,
    this.type,
    this.videoId,
  });

  VideoCommentCellModel copyWith({
    BeUser? beUser,
    int? commentId,
    String? content,
    String? createdAt,
    Creator? creator,
    int? fakeLikes,
    bool? feature,
    String? id,
    String? img,
    bool? isLike,
    bool? jump,
    int? jumpType,
    String? jumpUrl,
    bool? officialComment,
    int? parentId,
    int? replyNum,
    int? type,
    int? videoId,
  }) {
    return VideoCommentCellModel(
      beUser: beUser ?? this.beUser,
      commentId: commentId ?? this.commentId,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      creator: creator ?? this.creator,
      fakeLikes: fakeLikes ?? this.fakeLikes,
      feature: feature ?? this.feature,
      id: id ?? this.id,
      img: img ?? this.img,
      isLike: isLike ?? this.isLike,
      jump: jump ?? this.jump,
      jumpType: jumpType ?? this.jumpType,
      jumpUrl: jumpUrl ?? this.jumpUrl,
      officialComment: officialComment ?? this.officialComment,
      parentId: parentId ?? this.parentId,
      replyNum: replyNum ?? this.replyNum,
      type: type ?? this.type,
      videoId: videoId ?? this.videoId,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('beUser', beUser?.toJson())
      ..put('commentId', commentId)
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('creator', creator?.toJson())
      ..put('fakeLikes', fakeLikes)
      ..put('feature', feature)
      ..put('id', id)
      ..put('img', img)
      ..put('isLike', isLike)
      ..put('jump', jump)
      ..put('jumpType', jumpType)
      ..put('jumpUrl', jumpUrl)
      ..put('officialComment', officialComment)
      ..put('parentId', parentId)
      ..put('replyNum', replyNum)
      ..put('type', type)
      ..put('videoId', videoId);
  }

  VideoCommentCellModel.fromJson(Map<String, dynamic> json) {
    beUser = json['beUser'] != null ? BeUser.fromJson(json['beUser']) : null;
    commentId = json.asInt('commentId');
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    creator =
        json['creator'] != null ? Creator.fromJson(json['creator']) : null;
    fakeLikes = json.asInt('fakeLikes');
    feature = json.asBool('feature');
    id = json.asString('id');
    img = json.asString('img');
    isLike = json.asBool('isLike');
    jump = json.asBool('jump');
    jumpType = json.asInt('jumpType');
    jumpUrl = json.asString('jumpUrl');
    officialComment = json.asBool('officialComment');
    parentId = json.asInt('parentId');
    replyNum = json.asInt('replyNum');
    type = json.asInt('type');
    videoId = json.asInt('videoId');
  }

  static VideoCommentCellModel toBean(Map<String, dynamic> json) =>
      VideoCommentCellModel.fromJson(json);
}
