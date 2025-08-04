import 'package:tik_tok_app/model/community/community_info_model.dart';
import 'package:tik_tok_app/model/community/community_topic_model.dart';
import 'package:tik_tok_app/model/community/community_video_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class CommunityReleaseModel {
  int? dynamicType; //动态类型:1-图文 2-视频
  int? dynamicMark; //0-免费，1-vip，2-付费
  String? title; //动态标题
  String? contentText; //动态文本内容
  String? collectionName; //合集名称
  String? topic; //话题
  double? price; //价格
  String? contactInformation;
  List<String>? images; //图片
  List<String>? topics; //话题
  List<String>? topicNames; //话题
  CommunityVideoModel? video; //视频
  List<CommunityTopicModel>? topicList;
  List<CommunityInfoModel>? contents;

  CommunityReleaseModel({
    this.dynamicType,
    this.dynamicMark,
    this.title,
    this.contentText,
    this.collectionName,
    this.topic,
    this.price,
    this.images,
    this.topics,
    this.topicNames,
    this.video,
    this.contactInformation,
    this.topicList,
    this.contents,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicType', dynamicType)
      ..put('dynamicMark', dynamicMark)
      ..put('title', title)
      ..put('contentText', contentText)
      ..put('collectionName', collectionName)
      ..put('topic', topic)
      ..put('price', price)
      ..put('images', images)
      ..put('topics', topics)
      ..put("contactInformation", contactInformation)
      ..put('topicNames', topicNames)
      ..put('topicList', topicList)
      ..put('contents', contents)
      ..put('video', video?.toJson());
  }

  CommunityReleaseModel.fromJson(Map<String, dynamic> json) {
    dynamicType = json.asInt('dynamicType');
    dynamicMark = json.asInt('dynamicMark');
    title = json.asString('title');
    contentText = json.asString('contentText');
    contactInformation = json.asString('contactInformation');
    topic = json.asString('topic');
    price = json.asDouble('price');
    images = json.asList<String>('images');
    topics = json.asList<String>('topics');
    topicNames = json.asList<String>('topicNames');
    collectionName = json.asString('collectionName');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    topicList = json.asList<CommunityTopicModel>(
        'topicList', CommunityTopicModel.toBean);
    contents =
        json.asList<CommunityInfoModel>('contents', CommunityInfoModel.toBean);
  }

  static CommunityReleaseModel toBean(dynamic json) =>
      CommunityReleaseModel.fromJson(json);
}
