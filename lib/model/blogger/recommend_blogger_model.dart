import 'package:json2dart_safe/json2dart.dart';

class RecommendBloggerModel {
  String? base32;
  int? bu;
  String? cityCode;
  String? cityName;
  String? classifyName;
  String? createdAt;
  int? deRatio;
  int? fansGroupNum;
  double? goldDeRatio;
  bool? hasFansGroup;
  bool? hot;
  bool? isBase32;
  String? logo;
  int? longVideoNum;
  int? mark;
  String? mobile;
  String? nickName;
  String? provinceCode;
  String? provinceName;
  int? realFansGroupNum;
  bool? recommend;
  bool? selfVerify;
  int? shortVideoNum;
  int? sortNum;
  String? tagsTitle;
  int? totalNum;
  String? updatedAt;
  int? userId;
  List<int>? videoIds;
  int? workNum;

  RecommendBloggerModel({
    this.base32,
    this.bu,
    this.cityCode,
    this.cityName,
    this.classifyName,
    this.createdAt,
    this.deRatio,
    this.fansGroupNum,
    this.goldDeRatio,
    this.hasFansGroup,
    this.hot,
    this.isBase32,
    this.logo,
    this.longVideoNum,
    this.mark,
    this.mobile,
    this.nickName,
    this.provinceCode,
    this.provinceName,
    this.realFansGroupNum,
    this.recommend,
    this.selfVerify,
    this.shortVideoNum,
    this.sortNum,
    this.tagsTitle,
    this.totalNum,
    this.updatedAt,
    this.userId,
    this.videoIds,
    this.workNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('base32', this.base32)
      ..put('bu', this.bu)
      ..put('cityCode', this.cityCode)
      ..put('cityName', this.cityName)
      ..put('classifyName', this.classifyName)
      ..put('createdAt', this.createdAt)
      ..put('deRatio', this.deRatio)
      ..put('fansGroupNum', this.fansGroupNum)
      ..put('goldDeRatio', this.goldDeRatio)
      ..put('hasFansGroup', this.hasFansGroup)
      ..put('hot', this.hot)
      ..put('isBase32', this.isBase32)
      ..put('logo', this.logo)
      ..put('longVideoNum', this.longVideoNum)
      ..put('mark', this.mark)
      ..put('mobile', this.mobile)
      ..put('nickName', this.nickName)
      ..put('provinceCode', this.provinceCode)
      ..put('provinceName', this.provinceName)
      ..put('realFansGroupNum', this.realFansGroupNum)
      ..put('recommend', this.recommend)
      ..put('selfVerify', this.selfVerify)
      ..put('shortVideoNum', this.shortVideoNum)
      ..put('sortNum', this.sortNum)
      ..put('tagsTitle', this.tagsTitle)
      ..put('totalNum', this.totalNum)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('videoIds', this.videoIds)
      ..put('workNum', this.workNum);
  }

  RecommendBloggerModel.fromJson(Map<String, dynamic> json) {
    this.base32 = json.asString('base32');
    this.bu = json.asInt('bu');
    this.cityCode = json.asString('cityCode');
    this.cityName = json.asString('cityName');
    this.classifyName = json.asString('classifyName');
    this.createdAt = json.asString('createdAt');
    this.deRatio = json.asInt('deRatio');
    this.fansGroupNum = json.asInt('fansGroupNum');
    this.goldDeRatio = json.asDouble('goldDeRatio');
    this.hasFansGroup = json.asBool('hasFansGroup');
    this.hot = json.asBool('hot');
    this.isBase32 = json.asBool('isBase32');
    this.logo = json.asString('logo');
    this.longVideoNum = json.asInt('longVideoNum');
    this.mark = json.asInt('mark');
    this.mobile = json.asString('mobile');
    this.nickName = json.asString('nickName');
    this.provinceCode = json.asString('provinceCode');
    this.provinceName = json.asString('provinceName');
    this.realFansGroupNum = json.asInt('realFansGroupNum');
    this.recommend = json.asBool('recommend');
    this.selfVerify = json.asBool('selfVerify');
    this.shortVideoNum = json.asInt('shortVideoNum');
    this.sortNum = json.asInt('sortNum');
    this.tagsTitle = json.asString('tagsTitle');
    this.totalNum = json.asInt('totalNum');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.videoIds = json.asList<int>('videoIds', null);
    this.workNum = json.asInt('workNum');
  }

  static RecommendBloggerModel toBean(Map<String, dynamic> json) =>
      RecommendBloggerModel.fromJson(json);
}
