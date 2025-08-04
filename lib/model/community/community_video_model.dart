/*
 * @Author: wangdazhuang
 * @Date: 2024-10-22 16:20:31
 * @LastEditTime: 2025-02-20 14:18:22
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/model/community/community_video_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';
import 'package:tik_tok_app/env/environment_service.dart';
import 'package:tik_tok_app/model/community/video_tags_model.dart';
import 'package:tik_tok_app/model/play/cdn_model.dart';

class CommunityVideoModel {
  String? id;
  String? videoUrl;
  String? authKey;
  String? coverImg;
  List<String>? tagTitles;
  List<VideoTagsModel>? topicList;
  int? height;
  int? width;
  int? playTime;
  String? resourceTitle;
  String? title;
  String? checkSum;
  CdnRsp? cdnRes;
  double? betIncome; //猜视频购买金额
  int? betIncomeCount; //竞猜视频购买次数
  int? betLikes; //竞猜视频点赞次数
  int? betNum; //押注次数
  int? size;
  double? betPrice; //押注金额
  int? betWatchNum; //竞猜视频观看次数
  double? rankScore; //排名分数
  int? supportNum; //支持数
  int? win; //是否获胜：0-未开奖 1-获胜 2-未获胜
  int? videoId;

  String get cover => coverImg ?? '';

  ///播放地址
  String get playPath => Environment.buildAuthPlayUrlString(
      videoUrl: videoUrl, authKey: authKey, id: cdnRes?.id);

  CommunityVideoModel({
    this.id,
    this.videoUrl,
    this.authKey,
    this.coverImg,
    this.tagTitles,
    this.topicList,
    this.height,
    this.width,
    this.playTime,
    this.resourceTitle,
    this.title,
    this.checkSum,
    this.cdnRes,
    this.betIncome,
    this.betIncomeCount,
    this.betLikes,
    this.betNum,
    this.size,
    this.betPrice,
    this.betWatchNum,
    this.rankScore,
    this.supportNum,
    this.win,
    this.videoId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('videoUrl', videoUrl)
      ..put('authKey', authKey)
      ..put('coverImg', coverImg)
      ..put('tagTitles', tagTitles)
      ..put('topicList', topicList)
      ..put('height', height)
      ..put('width', width)
      ..put('playTime', playTime)
      ..put('resourceTitle', resourceTitle)
      ..put('title', title)
      ..put('checkSum', checkSum)
      ..put('cdnRes', cdnRes)
      ..put('betIncome', betIncome)
      ..put('betIncomeCount', betIncomeCount)
      ..put('betLikes', betLikes)
      ..put('betNum', betNum)
      ..put('size', size)
      ..put('betPrice', betPrice)
      ..put('betWatchNum', betWatchNum)
      ..put('rankScore', rankScore)
      ..put('supportNum', supportNum)
      ..put('win', win)
      ..put('videoId', videoId);
  }

  CommunityVideoModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    videoUrl = json.asString('videoUrl');
    authKey = json.asString('authKey');
    coverImg = json.asString('coverImg');
    tagTitles = json.asList<String>('tagTitles');
    topicList = json.asList<VideoTagsModel>('topicList', VideoTagsModel.toBean);
    height = json.asInt('height');
    width = json.asInt('width');
    playTime = json.asInt('playTime');
    resourceTitle = json.asString('resourceTitle');
    title = json.asString('title');
    checkSum = json.asString('checkSum');
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
    betIncome = json.asDouble('betIncome');
    betIncomeCount = json.asInt('betIncomeCount');
    betLikes = json.asInt('betLikes');
    betNum = json.asInt('betNum');
    size = json.asInt('size');
    betPrice = json.asDouble('betPrice');
    betWatchNum = json.asInt('betWatchNum');
    rankScore = json.asDouble('rankScore');
    supportNum = json.asInt('supportNum');
    win = json.asInt('win');
    videoId = json.asInt('videoId');
  }

  static CommunityVideoModel toBean(dynamic json) =>
      CommunityVideoModel.fromJson(json);
}
