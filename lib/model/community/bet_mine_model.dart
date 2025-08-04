import 'package:tik_tok_app/model/community/audio_model.dart';
import 'package:tik_tok_app/model/community/bet_record_model.dart';
import 'package:tik_tok_app/model/community/community_video_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class BetMineModel {
  int? betId; //竞猜ID
  int? betType; //下注类型：1-金币 2-VIP 3-观影券
  int? chessType; //竞猜类型：1-购买 2-点赞 3-观看
  int? draw; //是否已开奖：0-未开奖 1-蓝方胜 2-红方胜
  int? schedule; //进度: 1-竞猜下注 2-视频上架 3-赛后结算
  int? status; //活动状态：0-下架 1-开启
  int? support; //是否支持：0-否 1-蓝方 2-红方
  int? priceTotal; //总奖池
  int? betPrice; //下注金额：金币/VIP天数/观影券
  int? userId;
  int? videoId;
  int? win; //是否中奖：0-未开奖 1-中奖 2-未中奖
  double? videoProportion; //败方视频收益分成比例
  double? winNum; //中奖金额
  String? addedTime; //上架时间
  String? betTitle; //竞猜标题
  String? createdAt;
  String? endTime; //结束时间
  String? id;
  String? offTime; //下架时间
  String? startTime; //开始时间
  String? updatedAt;
  String? authKey;
  String? blueCoverImg; //蓝方封面图
  String? nickName;
  String? redCoverImg; //红方封面图
  String? title; //标题
  String? tradeNo; //订单号
  String? logo;
  CommunityVideoModel? blueVideo;
  CommunityVideoModel? redVideo;
  CdnRes? cdnRes;
  BetRecordModel? userBetRecord; //下注记录
  List<int>? priceList; //投注金额

  BetMineModel({
    this.betId,
    this.betType,
    this.chessType,
    this.draw,
    this.schedule,
    this.status,
    this.support,
    this.priceTotal,
    this.userId,
    this.videoId,
    this.videoProportion,
    this.winNum,
    this.win,
    this.addedTime,
    this.betTitle,
    this.createdAt,
    this.endTime,
    this.id,
    this.offTime,
    this.startTime,
    this.updatedAt,
    this.authKey,
    this.blueCoverImg,
    this.nickName,
    this.redCoverImg,
    this.title,
    this.tradeNo,
    this.logo,
    this.blueVideo,
    this.redVideo,
    this.cdnRes,
    this.userBetRecord,
    this.priceList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('betId', betId)
      ..put('betType', betType)
      ..put('chessType', chessType)
      ..put('draw', draw)
      ..put('schedule', schedule)
      ..put('status', status)
      ..put('support', support)
      ..put('priceTotal', priceTotal)
      ..put('betPrice', betPrice)
      ..put('userId', userId)
      ..put('videoId', videoId)
      ..put('videoProportion', videoProportion)
      ..put('winNum', winNum)
      ..put('win', win)
      ..put('addedTime', addedTime)
      ..put('betTitle', betTitle)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('offTime', offTime)
      ..put('startTime', startTime)
      ..put('updatedAt', updatedAt)
      ..put('authKey', authKey)
      ..put('blueCoverImg', blueCoverImg)
      ..put('nickName', nickName)
      ..put('redCoverImg', redCoverImg)
      ..put('title', title)
      ..put('tradeNo', tradeNo)
      ..put('logo', logo)
      ..put('blueVideo', blueVideo)
      ..put('redVideo', redVideo)
      ..put('cdnRes', cdnRes)
      ..put('userBetRecord', userBetRecord)
      ..put('priceList', priceList);
  }

  BetMineModel.fromJson(Map<String, dynamic> json) {
    betId = json.asInt('betId');
    betType = json.asInt('betType');
    chessType = json.asInt('chessType');
    draw = json.asInt('draw');
    schedule = json.asInt('schedule');
    status = json.asInt('status');
    support = json.asInt('support');
    priceTotal = json.asInt('priceTotal');
    betPrice = json.asInt('betPrice');
    userId = json.asInt('userId');
    videoId = json.asInt('videoId');
    videoProportion = json.asDouble('videoProportion');
    winNum = json.asDouble('winNum');
    win = json.asInt('win');
    addedTime = json.asString('addedTime');
    betTitle = json.asString('betTitle');
    createdAt = json.asString('createdAt');
    endTime = json.asString('endTime');
    id = json.asString('id');
    offTime = json.asString('offTime');
    startTime = json.asString('startTime');
    updatedAt = json.asString('updatedAt');
    authKey = json.asString('authKey');
    blueCoverImg = json.asString('blueCoverImg');
    nickName = json.asString('nickName');
    redCoverImg = json.asString('redCoverImg');
    title = json.asString('title');
    tradeNo = json.asString('tradeNo');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    blueVideo = json.asBean('blueVideo',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    redVideo = json.asBean('redVideo',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRes.fromJson(Map<String, dynamic>.from(v)));
    userBetRecord = json.asBean('userBetRecord',
        (v) => BetRecordModel.fromJson(Map<String, dynamic>.from(v)));
    priceList = json.asList<int>('priceList');
  }

  static BetMineModel toBean(dynamic json) => BetMineModel.fromJson(json);
}
