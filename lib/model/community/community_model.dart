import 'package:json2dart_safe/json2dart.dart';
import 'package:tik_tok_app/model/community/community_info_model.dart';
import 'package:tik_tok_app/model/community/community_video_model.dart';
import 'package:tik_tok_app/model/community/creator_model.dart';
import 'package:tik_tok_app/model/community/topic_model.dart';

class CommunityModel {
  String? title; //动态标题
  String? checkAt; //审核时间
  String? cityName; //城市名
  int? commentNum; //评论数
  String? content; //动态内容
  List<TopicModel>? topicList; //话题
  List<CommunityInfoModel>? contents;
  String? createdAt; //创建时间
  int? dynamicId; //动态id
  int? dynamicType; //动态类型:1-图文 2-视频
  int? dynamicImgType; //动态图片类型：1-短图，2-长图
  int? dynamicMark; //1-vip，2-付费
  List<String>? dynamicImg; //动态图片
  List<String>? images; //动态图片
  CommunityVideoModel? video; //视频
  CreatorModel? creator;
  int? videoId;
  int? watchNum; //浏览人数
  int? likes; //点赞次数
  int? fakeLikes; //伪造点赞次数
  int? realLikes; //真实点赞次数
  int? likesNum; //点赞次数
  int? favorites;
  int? fakeWatchTimes; //观看次数
  bool? isLike; //是否点赞
  bool? like;
  bool? isFavorite; //是否收藏
  bool? isAttention; // 是否关注
  bool? isUnlock; // 是否解锁
  bool? isUpUser; // 是否UP主
  bool? topDynamic; // 是否置顶
  bool? officialTopDynamic;
  bool? canWatch;
  double? gold; //价格
  double? price;
  double? imgHeight; //图片高度
  double? imgWidth; // 图片宽度
  int? status; //状态：1-未审核 2-已通过 3-已拒绝
  String? notPass; //审核不通过原因
  int? jumpType; //跳转类型 1、内部跳转 2、外部跳转
  String? jumpUrl; //跳转地址
  int? topSortNum; //置顶排序（大于0显示置顶标识）
  int? userId; //用户ID
  String? nickName; //用户昵称
  String? logo; //头像
  String? topic; //话题
  String? contentText;
  String? notes;
  String? contactInformation;
  int? upLevel; //UP主等级 ,初始为1级
  int? level; //用户等级 ,初始为0级
  int? medal; //当前佩戴的勋章
  int? gender; //用户性别 1-女,2-男,3-保密
  int? vipType; //用户会员类型 (0-普通用户; 1-体验卡; 2-浅网会员; 5-萝莉岛会员; 8-至尊会员)

  CommunityModel({
    this.title,
    this.checkAt,
    this.cityName,
    this.commentNum,
    this.content,
    this.topicList,
    this.contents,
    this.createdAt,
    this.dynamicId,
    this.dynamicType,
    this.dynamicImgType,
    this.dynamicMark,
    this.dynamicImg,
    this.images,
    this.video,
    this.creator,
    this.videoId,
    this.watchNum,
    this.likes,
    this.fakeLikes,
    this.realLikes,
    this.likesNum,
    this.favorites,
    this.fakeWatchTimes,
    this.isLike,
    this.like,
    this.isFavorite,
    this.isAttention,
    this.isUnlock,
    this.isUpUser,
    this.topDynamic,
    this.officialTopDynamic,
    this.canWatch,
    this.gold,
    this.price,
    this.imgHeight,
    this.imgWidth,
    this.status,
    this.notPass,
    this.jumpType,
    this.jumpUrl,
    this.topSortNum,
    this.userId,
    this.nickName,
    this.logo,
    this.topic,
    this.contentText,
    this.notes,
    this.contactInformation,
    this.upLevel,
    this.level,
    this.medal,
    this.gender,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('title', title)
      ..put('checkAt', checkAt)
      ..put('cityName', cityName)
      ..put('commentNum', commentNum)
      ..put('content', content)
      ..put('topicList', topicList)
      ..put('contents', contents)
      ..put('createdAt', createdAt)
      ..put('dynamicId', dynamicId)
      ..put('dynamicType', dynamicType)
      ..put('dynamicImgType', dynamicImgType)
      ..put('dynamicMark', dynamicMark)
      ..put('dynamicImg', dynamicImg)
      ..put('images', images)
      ..put('video', video)
      ..put('creator', creator)
      ..put('videoId', videoId)
      ..put('watchNum', watchNum)
      ..put('likes', likes)
      ..put('fakeLikes', fakeLikes)
      ..put('realLikes', realLikes)
      ..put('likesNum', likesNum)
      ..put('favorites', favorites)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('isLike', isLike)
      ..put('like', like)
      ..put('isFavorite', isFavorite)
      ..put('isAttention', isAttention)
      ..put('isUnlock', isUnlock)
      ..put('isUpUser', isUpUser)
      ..put('topDynamic', topDynamic)
      ..put('officialTopDynamic', officialTopDynamic)
      ..put('canWatch', canWatch)
      ..put('gold', gold)
      ..put('price', price)
      ..put('imgHeight', imgHeight)
      ..put('imgWidth', imgWidth)
      ..put('status', status)
      ..put('notPass', notPass)
      ..put('jumpType', jumpType)
      ..put('jumpUrl', jumpUrl)
      ..put('topSortNum', topSortNum)
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('topic', topic)
      ..put('contentText', contentText)
      ..put('notes', notes)
      ..put('contactInformation', contactInformation)
      ..put('upLevel', upLevel)
      ..put('level', level)
      ..put('medal', medal)
      ..put('gender', gender)
      ..put('vipType', vipType);
  }

  CommunityModel.fromJson(Map<String, dynamic> json) {
    title = json.asString('title');
    checkAt = json.asString('checkAt');
    cityName = json.asString('cityName');
    commentNum = json.asInt('commentNum');
    content = json.asString('content');
    topicList = json.asList<TopicModel>('topicList', TopicModel.toBean);
    contents =
        json.asList<CommunityInfoModel>('contents', CommunityInfoModel.toBean);
    createdAt = json.asString('createdAt');
    dynamicId = json.asInt('dynamicId');
    dynamicType = json.asInt('dynamicType');
    dynamicImgType = json.asInt('dynamicImgType');
    dynamicMark = json.asInt('dynamicMark');
    dynamicImg = json.asList<String>('dynamicImg');
    images = json.asList<String>('images');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    creator = json.asBean(
        'creator', (v) => CreatorModel.fromJson(Map<String, dynamic>.from(v)));
    videoId = json.asInt('videoId');
    watchNum = json.asInt('watchNum');
    likes = json.asInt('likes');
    fakeLikes = json.asInt('fakeLikes');
    realLikes = json.asInt('realLikes');
    likesNum = json.asInt('likesNum');
    favorites = json.asInt('favorites');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    isLike = json.asBool('isLike');
    like = json.asBool('like');
    isFavorite = json.asBool('isFavorite');
    isAttention = json.asBool('isAttention');
    isUnlock = json.asBool('isUnlock');
    isUpUser = json.asBool('isUpUser');
    topDynamic = json.asBool('topDynamic');
    officialTopDynamic = json.asBool('officialTopDynamic');
    canWatch = json.asBool('canWatch');
    gold = json.asDouble('gold');
    price = json.asDouble('price');
    imgHeight = json.asDouble('imgHeight');
    imgWidth = json.asDouble('imgWidth');
    status = json.asInt('status');
    notPass = json.asString('notPass');
    jumpType = json.asInt('jumpType');
    jumpUrl = json.asString('jumpUrl');
    topSortNum = json.asInt('topSortNum');
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    topic = json.asString('topic');
    contentText = json.asString('contentText');
    notes = json.asString('notes');
    contactInformation = json.asString('contactInformation');
    upLevel = json.asInt('upLevel');
    level = json.asInt('level');
    medal = json.asInt('medal');
    gender = json.asInt('gender');
    vipType = json.asInt('vipType');
  }

  static CommunityModel toBean(dynamic json) => CommunityModel.fromJson(json);
}
