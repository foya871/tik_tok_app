import 'package:json2dart_safe/json2dart.dart';
import 'package:tik_tok_app/model/community/creator_model.dart';

class CommentDynamicModel {
  int? beUserId;
  String? beUserName;
  int? commentId;
  String? content;
  String? createdAt;
  int? fakeLikes;
  int? gossipId;
  int? videoId;
  int? dynamicId;
  String? id;
  List<String>? img;
  bool? isLike;
  bool? jump;
  int? jumpType;
  String? jumpUrl;
  String? logo;
  String? nickName;
  bool? officialComment;
  int? parentId;
  int? replyNum;
  int? type;
  int? userId;
  int? vipType;
  int? upLevel; //UP主等级 ,初始为1级
  int? level; //用户等级 ,初始为0级
  int? medal; //当前佩戴的勋章
  bool? author;
  CreatorModel? creator;

  CommentDynamicModel({
    this.beUserId,
    this.beUserName,
    this.commentId,
    this.content,
    this.createdAt,
    this.fakeLikes,
    this.gossipId,
    this.videoId,
    this.dynamicId,
    this.id,
    this.img,
    this.isLike,
    this.jump,
    this.jumpType,
    this.jumpUrl,
    this.logo,
    this.nickName,
    this.officialComment,
    this.parentId,
    this.replyNum,
    this.type,
    this.userId,
    this.vipType,
    this.upLevel,
    this.level,
    this.medal,
    this.author,
    this.creator,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('beUserId', beUserId)
      ..put('beUserName', beUserName)
      ..put('commentId', commentId)
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('fakeLikes', fakeLikes)
      ..put('gossipId', gossipId)
      ..put('id', id)
      ..put('img', img)
      ..put('isLike', isLike)
      ..put('jump', jump)
      ..put('jumpType', jumpType)
      ..put('jumpUrl', jumpUrl)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('officialComment', officialComment)
      ..put('parentId', parentId)
      ..put('replyNum', replyNum)
      ..put('type', type)
      ..put('userId', userId)
      ..put('vipType', vipType)
      ..put('videoId', videoId)
      ..put('creator', creator)
      ..put('upLevel', upLevel)
      ..put('level', level)
      ..put('medal', medal)
      ..put('author', author)
      ..put('dynamicId', dynamicId);
  }

  CommentDynamicModel.fromJson(Map<String, dynamic> json) {
    beUserId = json.asInt('beUserId');
    beUserName = json.asString('beUserName');
    commentId = json.asInt('commentId');
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    fakeLikes = json.asInt('fakeLikes');
    gossipId = json.asInt('gossipId');
    id = json.asString('id');
    img = json.asList<String>('img', null);
    isLike = json.asBool('isLike');
    jump = json.asBool('jump');
    jumpType = json.asInt('jumpType');
    jumpUrl = json.asString('jumpUrl');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    officialComment = json.asBool('officialComment');
    parentId = json.asInt('parentId');
    replyNum = json.asInt('replyNum');
    type = json.asInt('type');
    userId = json.asInt('userId');
    dynamicId = json.asInt('dynamicId');
    videoId = json.asInt('videoId');
    upLevel = json.asInt('upLevel');
    level = json.asInt('level');
    medal = json.asInt('medal');
    author = json.asBool('author');
    creator = json.asBean(
        'creator', (v) => CreatorModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommentDynamicModel toBean(Map<String, dynamic> json) =>
      CommentDynamicModel.fromJson(json);
}
