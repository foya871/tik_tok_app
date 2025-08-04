import 'dart:math';

import 'package:json2dart_safe/json2dart.dart';

import '../utils/enum.dart';
import 'axis_cover.dart';
import 'classify/classify_models.dart';

class VideoBaseModel extends AxisCover {
  bool attention;
  final ClassifyModel classify;
  final int commentNum;
  final List<String> coverImg;
  final String createdAt;
  int fakeLikes;
  final int fakeShareNum;
  final int fakeWatchNum;
  final int height;
  bool like;
  final String logo;
  final String nickName;
  final String playPath;
  final int playTime;
  final String previewUrl;
  final double price;
  final String reviewDate;
  final int searchNum;
  final int size;
  final List<String> tagTitles;
  final String title;
  final String updatedAt;
  final int userId;
  final List<String> verticalImg;
  final int videoId;
  final VideoMarkType videoMark;
  final VideoTypeEnum videoType;
  final String videoUrl;
  final int width;
  final int status;
  final String notPass;

  @override
  String get hCover => coverImg.firstOrNull ?? '';
  @override
  String get vCover => verticalImg.firstOrNull ?? '';

  bool get isShort => videoMark == VideoMarkTypeEnum.short;

  void onToggleLikeSuccess() {
    if (like) {
      fakeLikes--;
      if (fakeLikes < 0) fakeLikes = 0;
    } else {
      fakeLikes++;
    }
    like = !like;
  }

  void onToggleAttention() => attention = !attention;

  VideoBaseModel.empty() : this.fromJson({});

  VideoBaseModel.fromJson(Map<String, dynamic> json)
      : attention = json.asBool('attention'),
        classify =
            json.asBean<ClassifyModel>('classify', ClassifyModel.toBean) ??
                ClassifyModel.empty(),
        commentNum = max(json.asInt('commentNum'), 0),
        coverImg = json.asList<String>('coverImg') ?? [],
        createdAt = json.asString('createdAt'),
        fakeLikes = json.asInt('fakeLikes'),
        fakeShareNum = json.asInt('fakeShareNum'),
        fakeWatchNum = json.asInt('fakeWatchNum'),
        height = json.asInt('height'),
        like = json.asBool('like'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        playPath = json.asString('playPath'),
        playTime = json.asInt('playTime'),
        previewUrl = json.asString('previewUrl'),
        price = json.asDouble('price'),
        reviewDate = json.asString('reviewDate'),
        searchNum = json.asInt('searchNum'),
        size = json.asInt('size'),
        tagTitles = json.asList<String>('tagTitles') ?? [],
        title = json.asString('title'),
        updatedAt = json.asString('updatedAt'),
        userId = json.asInt('userId'),
        verticalImg = json.asList<String>('verticalImg') ?? [],
        videoId = json.asInt('videoId'),
        videoMark = json.asInt('videoMark'),
        videoType = json.asInt('videoType'),
        videoUrl = json.asString('videoUrl'),
        width = json.asInt('width'),
        status = json.asInt('status'),
        notPass = json.asString('notPass');

  static dynamic toBean(Map json) =>
      VideoBaseModel.fromJson(Map<String, dynamic>.from(json));
}

class VideoBaseModelWithIndex {
  final VideoBaseModel video;
  int index;

  int get rank => index + 1;

  VideoBaseModelWithIndex({required this.index, required this.video});

  static List<VideoBaseModelWithIndex> fromList(List<VideoBaseModel> vidoes,
      {int offset = 0}) {
    return List.generate(
      vidoes.length,
      (i) => VideoBaseModelWithIndex(index: i + offset, video: vidoes[i]),
    );
  }
}
