import 'package:json2dart_safe/json2dart.dart';

import 'original_publish_model.dart';

class OriginalPurchaseModel {
  String? address;
  int? belongsId;
  String? belongsLogo;
  String? buyAt;
  int? buyNum;
  int? buyerId;
  String? buyerLogo;
  String? buyerNickName;
  String? contactDetails;
  String? coverImg;
  String? createdAt;
  int? currencyType;
  String? detailAddress;
  String? endAt;
  String? id;
  bool? isArrived;
  bool? isUpShow;
  String? name;
  String? orderRemarkInfo;
  int? price;
  int? productId;
  String? productTitle;
  int? status;
  String? tradeNo;
  String? updatedAt;
  bool? isOrigin;
  CertVideo? certVideo;
  List<String>? images;

  OriginalPurchaseModel({
    this.address,
    this.belongsId,
    this.belongsLogo,
    this.buyAt,
    this.buyNum,
    this.buyerId,
    this.buyerLogo,
    this.buyerNickName,
    this.contactDetails,
    this.coverImg,
    this.createdAt,
    this.currencyType,
    this.detailAddress,
    this.endAt,
    this.id,
    this.isArrived,
    this.isUpShow,
    this.name,
    this.orderRemarkInfo,
    this.price,
    this.productId,
    this.productTitle,
    this.status,
    this.tradeNo,
    this.updatedAt,
    this.isOrigin,
    this.certVideo,
    this.images,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('address', address)
      ..put('belongsId', belongsId)
      ..put('belongsLogo', belongsLogo)
      ..put('buyAt', buyAt)
      ..put('buyNum', buyNum)
      ..put('buyerId', buyerId)
      ..put('buyerLogo', buyerLogo)
      ..put('buyerNickName', buyerNickName)
      ..put('contactDetails', contactDetails)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('currencyType', currencyType)
      ..put('detailAddress', detailAddress)
      ..put('endAt', endAt)
      ..put('images', images)
      ..put('id', id)
      ..put('isArrived', isArrived)
      ..put('isUpShow', isUpShow)
      ..put('name', name)
      ..put('orderRemarkInfo', orderRemarkInfo)
      ..put('price', price)
      ..put('productId', productId)
      ..put('productTitle', productTitle)
      ..put('status', status)
      ..put('tradeNo', tradeNo)
      ..put('updatedAt', updatedAt)
      ..put('certVideo', certVideo?.toJson())
      ..put('isOrigin', isOrigin);
  }

  OriginalPurchaseModel.fromJson(Map<String, dynamic> json) {
    address = json.asString('address');
    belongsId = json.asInt('belongsId');
    belongsLogo = json.asString('belongsLogo');
    buyAt = json.asString('buyAt');
    buyNum = json.asInt('buyNum');
    buyerId = json.asInt('buyerId');
    buyerLogo = json.asString('buyerLogo');
    buyerNickName = json.asString('buyerNickName');
    contactDetails = json.asString('contactDetails');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    currencyType = json.asInt('currencyType');
    detailAddress = json.asString('detailAddress');
    endAt = json.asString('endAt');
    id = json.asString('id');
    images = json.asList<String>('images') ?? [];
    isArrived = json.asBool('isArrived');
    isUpShow = json.asBool('isUpShow');
    name = json.asString('name');
    orderRemarkInfo = json.asString('orderRemarkInfo');
    price = json.asInt('price');
    productId = json.asInt('productId');
    productTitle = json.asString('productTitle');
    status = json.asInt('status');
    tradeNo = json.asString('tradeNo');
    updatedAt = json.asString('updatedAt');
    isOrigin = json.asBool('isOrigin');
    certVideo = json.asBean(
        'certVideo', (v) => CertVideo.fromJson(Map<String, dynamic>.from(v)));
  }

  static OriginalPurchaseModel toBean(Map<String, dynamic> json) =>
      OriginalPurchaseModel.fromJson(json);
}
