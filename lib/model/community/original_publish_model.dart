import 'package:json2dart_safe/json2dart.dart';

class OriginalPublishModel {
  int? belongsId;
  String? belongsLogo;
  int? buyNum;
  CertVideo? certVideo;
  String? createdAt;
  String? id;
  List<String>? images;
  bool? isOrigin;
  int? price;
  int? productId;
  int? sortNum;
  int? status;
  int? sumIncome;
  String? title;
  String? updatedAt;
  String? buyAt;
  int? buyerId;
  String? buyerNickName;
  String? buyerLogo;
  String? tradeNo;
  bool? videoCert;

  OriginalPublishModel({
    this.belongsId,
    this.buyNum,
    this.certVideo,
    this.createdAt,
    this.id,
    this.images,
    this.isOrigin,
    this.price,
    this.productId,
    this.sortNum,
    this.status,
    this.sumIncome,
    this.title,
    this.updatedAt,
    this.buyAt,
    this.buyerId,
    this.buyerNickName,
    this.buyerLogo,
    this.tradeNo,
    this.videoCert,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('belongsId', belongsId)
      ..put('belongsLogo', belongsLogo)
      ..put('buyNum', buyNum)
      ..put('certVideo', certVideo?.toJson())
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('images', images)
      ..put('isOrigin', isOrigin)
      ..put('price', price)
      ..put('productId', productId)
      ..put('sortNum', sortNum)
      ..put('status', status)
      ..put('sumIncome', sumIncome)
      ..put('title', title)
      ..put('updatedAt', updatedAt)
      ..put('buyAt', buyAt)
      ..put('buyerId', buyerId)
      ..put('buyerNickName', buyerNickName)
      ..put('buyerLogo', buyerLogo)
      ..put('tradeNo', tradeNo)
      ..put('videoCert', videoCert);
  }

  OriginalPublishModel.fromJson(Map<String, dynamic> json) {
    belongsId = json.asInt('belongsId');
    belongsLogo = json.asString('belongsLogo');
    buyNum = json.asInt('buyNum');
    certVideo = json.asBean(
        'certVideo', (v) => CertVideo.fromJson(Map<String, dynamic>.from(v)));
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    images = json.asList<String>('images') ?? [];
    isOrigin = json.asBool('isOrigin');
    price = json.asInt('price');
    productId = json.asInt('productId');
    sortNum = json.asInt('sortNum');
    status = json.asInt('status');
    sumIncome = json.asInt('sumIncome');
    title = json.asString('title');
    updatedAt = json.asString('updatedAt');
    buyAt = json.asString('buyAt');
    buyerId = json.asInt('buyerId');
    buyerNickName = json.asString('buyerNickName');
    buyerLogo = json.asString('buyerLogo');
    tradeNo = json.asString('tradeNo');
    videoCert = json.asBool('videoCert');
  }

  static OriginalPublishModel toBean(Map<String, dynamic> json) =>
      OriginalPublishModel.fromJson(json);
}

class CertVideo {
  String? authKey;
  List<String>? coverImg;
  String? fileId;
  int? playTime;
  int? size;
  int? type;
  String? url;

  CertVideo({
    this.authKey,
    this.coverImg,
    this.fileId,
    this.playTime,
    this.size,
    this.type,
    this.url,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authKey', authKey)
      ..put('coverImg', coverImg)
      ..put('fileId', fileId)
      ..put('playTime', playTime)
      ..put('size', size)
      ..put('type', type)
      ..put('url', url);
  }

  CertVideo.fromJson(Map<String, dynamic> json) {
    authKey = json.asString('authKey');
    coverImg = json.asList<String>('coverImg', null);
    fileId = json.asString('fileId');
    playTime = json.asInt('playTime');
    size = json.asInt('size');
    type = json.asInt('type');
    url = json.asString('url');
  }
}
