import 'package:flutter/foundation.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../env/environment_service.dart';
import '../../utils/enum.dart';
import '../axis_cover.dart';
import '../video_base_model.dart';
import 'cdn_model.dart';

class VideoDetail extends AxisCover {
  final String authKey;
  bool canWatch;
  CdnRsp cdnRes;
  final String checkSum;
  final int commentNum;
  final List<String> coverImg;
  final String createdAt;
  int fakeLikes;
  final int fakeWatchNum;
  final int height;
  bool like;
  final String logo;
  final String nickName;
  final String playPath;
  final int playTime;
  final double price;
  final VideoReasonTypeEnum reasonType;
  final int size;
  final String subtitle;
  final List<String> tagTitles;
  final String title;
  final int userId;
  final List<String> verticalImg;
  final int videoId;
  final int videoMark;
  final VideoTypeEnum videoType;
  final String videoUrl;
  final int width;

  @override
  String get hCover => coverImg.firstOrNull ?? '';

  @override
  String get vCover => verticalImg.firstOrNull ?? '';

  String get authPlayUrl {
    // if (kDebugMode) {
    //   return 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4';
    // }
    return Environment.buildAuthPlayUrlString(
      videoUrl: videoUrl,
      authKey: authKey,
      id: cdnRes.id,
    );
  }

  // void onToggleFavoriteSuccess() {
  //   if (favorite) {
  //     favorites--;
  //     if (favorites < 0) favorites = 0;
  //   } else {
  //     favorites++;
  //   }
  //   favorite = !favorite;
  // }

  void onToggleLikeSuccess() {
    if (like) {
      fakeLikes--;
      if (fakeLikes < 0) fakeLikes = 0;
    } else {
      fakeLikes++;
    }
    like = !like;
  }

  VideoDetail.fromJson(Map<String, dynamic> json)
      : authKey = json.asString('authKey'),
        canWatch = json.asBool('canWatch'),
        cdnRes = json.asBean<CdnRsp>('cdnRes', CdnRsp.toBean) ?? CdnRsp.empty(),
        checkSum = json.asString('checkSum'),
        commentNum = json.asInt('commentNum'),
        coverImg = json.asList<String>('coverImg') ?? [],
        createdAt = json.asString('createdAt'),
        fakeLikes = json.asInt('fakeLikes'),
        height = json.asInt('height'),
        fakeWatchNum = json.asInt('fakeWatchNum'),
        like = json.asBool('like'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        playPath = json.asString('playPath'),
        playTime = json.asInt('playTime'),
        price = json.asDouble('price'),
        reasonType = json.asInt('reasonType'),
        size = json.asInt('size'),
        subtitle = json.asString('subtitle'),
        tagTitles = json.asList<String>('tagTitles') ?? [],
        title = json.asString('title'),
        userId = json.asInt('userId'),
        verticalImg = json.asList<String>('verticalImg') ?? [],
        videoId = json.asInt('videoId'),
        videoMark = json.asInt('videoMark'),
        videoType = json.asInt('videoType'),
        videoUrl = json.asString('videoUrl'),
        width = json.asInt('width');

  static dynamic toBean(Map json) =>
      VideoDetail.fromJson(Map<String, dynamic>.from(json));
}

// 短视频详情
// 和base 结构相同, 部分值不同，取一个不同的名字，避免混淆
class ShortVideoDetailModel extends VideoDetail {
  ShortVideoDetailModel.fromJson(super.json) : super.fromJson();

  // String get authPlayUrl {
  //   // if (kDebugMode) {
  //   //   return 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4';
  //   // }
  //   return Environment.buildAuthPlayUrlString(
  //       videoUrl: videoUrl, authKey: authKey);
  // }
}
