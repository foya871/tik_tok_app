import 'package:tik_tok_app/model/community/creator_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class BetRecordModel {
  int? betId; //竞猜ID
  int? betPrice; //下注金额：金币/VIP天数/观影券
  int? betType; //下注类型：1-金币 2-VIP 3-观影券
  int? userId;
  int? videoId;
  int? win; //是否中奖：0-未开奖 1-中奖 2-未中奖
  double? winNum; //中奖金额
  String? betTitle; //竞猜标题
  String? blueCoverImg; //蓝方封面图
  String? createdAt;
  String? id;
  String? nickName; //用户昵称
  String? redCoverImg; //红方封面图
  String? title; //标题
  String? tradeNo; //订单号
  String? updatedAt;
  CreatorModel? creator;

  BetRecordModel({
    this.betId,
    this.betPrice,
    this.betType,
    this.userId,
    this.videoId,
    this.win,
    this.winNum,
    this.betTitle,
    this.blueCoverImg,
    this.createdAt,
    this.id,
    this.nickName,
    this.redCoverImg,
    this.title,
    this.tradeNo,
    this.updatedAt,
    this.creator,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('betId', betId)
      ..put('betPrice', betPrice)
      ..put('betType', betType)
      ..put('userId', userId)
      ..put('videoId', videoId)
      ..put('win', win)
      ..put('winNum', winNum)
      ..put('betTitle', betTitle)
      ..put('blueCoverImg', blueCoverImg)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('nickName', nickName)
      ..put('redCoverImg', redCoverImg)
      ..put('title', title)
      ..put('tradeNo', tradeNo)
      ..put('updatedAt', updatedAt)
      ..put('creator', creator);
  }

  BetRecordModel.fromJson(Map<String, dynamic> json) {
    betId = json.asInt('betId');
    betPrice = json.asInt('betPrice');
    betType = json.asInt('betType');
    userId = json.asInt('userId');
    videoId = json.asInt('videoId');
    win = json.asInt('win');
    winNum = json.asDouble('winNum');
    betTitle = json.asString('betTitle');
    blueCoverImg = json.asString('blueCoverImg');
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    nickName = json.asString('nickName');
    redCoverImg = json.asString('redCoverImg');
    title = json.asString('title');
    tradeNo = json.asString('tradeNo');
    updatedAt = json.asString('updatedAt');
    creator = json.asBean(
        'creator', (v) => CreatorModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static BetRecordModel toBean(dynamic json) => BetRecordModel.fromJson(json);
}
