/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:24:29
 * @LastEditTime: 2024-10-16 19:13:06
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /tik_tok_app/lib/src/model/user/user_info_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';
import '../../utils/enum.dart';

class UserInfo {
  String? account;
  int? adultGameFreeNum;
  int? aiNum;
  // int? aiMovie;
  String? area;
  bool? attentionHe;
  bool? attention;
  String? bgImg;
  String? bgImgReview;
  int? bgImgStatus;
  bool? bindAccount;
  bool? blogger;
  int? bu;
  String? bust;
  String? cityName;
  String? cityCode;
  String? provinceName;
  String? provinceCode;
  String? expiredAIVip;
  String? expiredGold;
  String? expiredVip;
  String? chatExpiredVip;
  int? favoritesNum;
  bool? forbiddenWord;
  String? freeVip;
  int? freeWatches;
  bool? gameVip;
  bool? isContactInformation;
  int? gender;
  int? autoplayStatus; //1-自动播放 2-手动播放
  int? medal;
  int? upLevel;
  int? worksScore;
  int? goldWatchNum;
  String? imgDomain;
  String? inviteCode;
  int? inviteUserNum;
  int? level;
  int? likeNum;
  int? canDownloadNum; //可下载次数

////登陆状态 1-登陆中 2-已退出
  int? loginStatus;
  String? logo;
  String? mobile;
  String? nickName;
  int? noticeNotReadNum;
  String? personSign;
  int? playNum;
  String? proxyCode;
  int? proxyGrade;
  bool? recharge;
  String? token;
  int? ua;
  UserUpType? upType;
  int? userId;
  int? getLike;
  int? commentNum;
  double? vipGoldVideoDis;
  int? vipType;
  int? chatVipType;
  int? watched;
  int? workNum;
  int? totalNum;
  bool? isInterest;
  int? chatMsgNum; //剩余聊天次数
  int? dynNum; //帖子数
  int? longVideoNum; //长视频数
  int? shortVideoNum; //短视频数
  int? collectionNum; //合集数
  int? hasFansGroup; //粉丝团专属数
  int? infoNum; //资讯数
  int? playlistNum; //播单数
  int? adId; //
  String? birthday; //生日
  String? adImage; //生日
  String? adJump; //生日
  int? height; //身高
  int? weight; //体重
  String? prefer; //偏好
  String? bodyShape; //体型
  String? emotion; //感情状况
  String? intention; //交友目的
  List<String>? newFans;
  int? fansGroupNum;
  bool? fansMember;
  int? age;
  int? modifyNum; //剩余修改次数
  String? contactInformation; //联系方式
  int? contactInformationWatchNum; //联系方式查看人数
  int? contactInformationNum; //联系方式vip查看次数
  int? dynamicNum; //作品评分
  bool? liveVip;
  bool? scoreFlag;
  int? userPoints; //用户积分
  int? vipStatus; //会员状态

  UserInfo({
    this.account,
    this.adultGameFreeNum,
    this.aiNum,
    // this.aiMovie,
    this.area,
    this.attentionHe,
    this.attention,
    this.bgImg,
    this.bgImgReview,
    this.bgImgStatus,
    this.bindAccount,
    this.blogger,
    this.bu,
    this.bust,
    this.cityName,
    this.cityCode,
    this.provinceName,
    this.provinceCode,
    this.expiredAIVip,
    this.expiredGold,
    this.expiredVip,
    this.chatExpiredVip,
    this.favoritesNum,
    this.forbiddenWord,
    this.freeVip,
    this.freeWatches,
    this.gameVip,
    this.isContactInformation,
    this.gender,
    this.autoplayStatus,
    this.medal,
    this.upLevel,
    this.worksScore,
    this.goldWatchNum,
    this.imgDomain,
    this.inviteCode,
    this.inviteUserNum,
    this.level,
    this.likeNum,
    this.loginStatus,
    this.logo,
    this.mobile,
    this.nickName,
    this.noticeNotReadNum,
    this.personSign,
    this.playNum,
    this.proxyCode,
    this.proxyGrade,
    this.recharge,
    this.token,
    this.ua,
    this.upType,
    this.userId,
    this.getLike,
    this.commentNum,
    this.vipGoldVideoDis,
    this.vipType,
    this.chatVipType,
    this.watched,
    this.workNum,
    this.totalNum,
    this.dynamicNum,
    this.isInterest,
    this.chatMsgNum,
    this.dynNum,
    this.longVideoNum,
    this.shortVideoNum,
    this.infoNum,
    this.playlistNum,
    this.adId,
    this.birthday,
    this.adJump,
    this.adImage,
    this.height,
    this.weight,
    this.prefer,
    this.bodyShape,
    this.emotion,
    this.intention,
    this.fansGroupNum,
    this.age,
    this.modifyNum,
    this.contactInformation,
    this.contactInformationWatchNum,
    this.contactInformationNum,
    this.fansMember,
    this.liveVip,
    this.scoreFlag,
    this.userPoints,
    this.vipStatus,
    this.canDownloadNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('account', account)
      ..put('adultGameFreeNum', adultGameFreeNum)
      ..put('aiNum', aiNum)
      ..put('liveVip', liveVip)
      ..put('scoreFlag', scoreFlag)
      ..put('area', area)
      ..put('attentionHe', attentionHe)
      ..put('attention', attention)
      ..put('bgImg', bgImg)
      ..put('bgImgReview', bgImgReview)
      ..put('bgImgStatus', bgImgStatus)
      ..put('bindAccount', bindAccount)
      ..put('blogger', blogger)
      ..put('bu', bu)
      ..put('bust', bust)
      ..put('cityName', cityName)
      ..put('cityCode', cityCode)
      ..put('provinceCode', provinceCode)
      ..put('provinceName', provinceName)
      ..put('expiredAIVip', expiredAIVip)
      ..put('expiredGold', expiredGold)
      ..put('expiredVip', expiredVip)
      ..put('chatExpiredVip', chatExpiredVip)
      ..put('favoritesNum', favoritesNum)
      ..put('forbiddenWord', forbiddenWord)
      ..put('freeVip', freeVip)
      ..put('freeWatches', freeWatches)
      ..put('gameVip', gameVip)
      ..put('isContactInformation', isContactInformation)
      ..put('gender', gender)
      ..put('autoplayStatus', autoplayStatus)
      ..put('medal', medal)
      ..put('upLevel', upLevel)
      ..put('worksScore', worksScore)
      ..put('goldWatchNum', goldWatchNum)
      ..put('imgDomain', imgDomain)
      ..put('inviteCode', inviteCode)
      ..put('inviteUserNum', inviteUserNum)
      ..put('level', level)
      ..put('likeNum', likeNum)
      ..put('loginStatus', loginStatus)
      ..put('logo', logo)
      ..put('mobile', mobile)
      ..put('nickName', nickName)
      ..put('noticeNotReadNum', noticeNotReadNum)
      ..put('personSign', personSign)
      ..put('playNum', playNum)
      ..put('proxyCode', proxyCode)
      ..put('proxyGrade', proxyGrade)
      ..put('recharge', recharge)
      ..put('token', token)
      ..put('ua', ua)
      ..put('upType', upType)
      ..put('userId', userId)
      ..put('getLike', getLike)
      ..put('commentNum', commentNum)
      ..put('vipGoldVideoDis', vipGoldVideoDis)
      ..put('vipType', vipType)
      ..put('chatVipType', chatVipType)
      ..put('watched', watched)
      ..put('workNum', workNum)
      ..put('dynamicNum', dynamicNum)
      ..put('isInterest', isInterest)
      ..put('totalNum', totalNum)
      ..put('chatMsgNum', chatMsgNum)
      ..put('dynNum', dynNum)
      ..put('longVideoNum', longVideoNum)
      ..put('shortVideoNum', shortVideoNum)
      ..put('collectionNum', collectionNum)
      ..put('hasFansGroup', hasFansGroup)
      ..put('newFans', newFans)
      ..put('infoNum', infoNum)
      ..put('playlistNum', adId)
      ..put('birthday', birthday)
      ..put('birthday', adImage)
      ..put('birthday', adJump)
      ..put('height', height)
      ..put('weight', weight)
      ..put('prefer', prefer)
      ..put('bodyShape', bodyShape)
      ..put('emotion', emotion)
      ..put('intention', intention)
      ..put('fansGroupNum', fansGroupNum)
      ..put('age', age)
      ..put('modifyNum', modifyNum)
      ..put('contactInformation', contactInformation)
      ..put('contactInformationWatchNum', contactInformationWatchNum)
      ..put('contactInformationNum', contactInformationNum)
      ..put('worksScore', worksScore)
      ..put('fansMember', fansMember)
      ..put('userPoints', userPoints)
      ..put('vipStatus', vipStatus)
      ..put('canDownloadNum', canDownloadNum);
  }

  UserInfo.fromJson(Map<String, dynamic> json) {
    account = json.asString('account');
    adultGameFreeNum = json.asInt('adultGameFreeNum');
    aiNum = json.asInt('aiNum');
    liveVip = json.asBool('liveVip');
    scoreFlag = json.asBool('scoreFlag');
    area = json.asString('area');
    attentionHe = json.asBool('attentionHe');
    attention = json.asBool('attention');
    bgImg = json.asString('bgImg');
    bgImgReview = json.asString('bgImgReview');
    bgImgStatus = json.asInt('bgImgStatus');
    bindAccount = json.asBool('bindAccount');
    blogger = json.asBool('blogger');
    bu = json.asInt('bu');
    bust = json.asString('bust');
    cityName = json.asString('cityName');
    cityCode = json.asString('cityCode');
    provinceCode = json.asString('provinceCode');
    provinceName = json.asString('provinceName');
    expiredAIVip = json.asString('expiredAIVip');
    expiredGold = json.asString('expiredGold');
    expiredVip = json.asString('expiredVip');
    chatExpiredVip = json.asString('chatExpiredVip');
    favoritesNum = json.asInt('favoritesNum');
    forbiddenWord = json.asBool('forbiddenWord');
    freeVip = json.asString('freeVip');
    freeWatches = json.asInt('freeWatches');
    gameVip = json.asBool('gameVip');
    isContactInformation = json.asBool('isContactInformation');
    gender = json.asInt('gender');
    autoplayStatus = json.asInt('autoplayStatus');
    medal = json.asInt('medal');
    upLevel = json.asInt('upLevel');
    worksScore = json.asInt('worksScore');
    goldWatchNum = json.asInt('goldWatchNum');
    imgDomain = json.asString('imgDomain');
    inviteCode = json.asString('inviteCode');
    inviteUserNum = json.asInt('inviteUserNum');
    level = json.asInt('level');
    age = json.asInt('age');
    likeNum = json.asInt('likeNum');
    loginStatus = json.asInt('loginStatus');
    logo = json.asString('logo');
    mobile = json.asString('mobile');
    nickName = json.asString('nickName');
    noticeNotReadNum = json.asInt('noticeNotReadNum');
    personSign = json.asString('personSign');
    playNum = json.asInt('playNum');
    proxyCode = json.asString('proxyCode');
    proxyGrade = json.asInt('proxyGrade');
    recharge = json.asBool('recharge');
    token = json.asString('token');
    ua = json.asInt('ua');
    upType = json.asInt('upType');
    userId = json.asInt('userId');
    getLike = json.asInt('getLike');
    commentNum = json.asInt('commentNum');
    vipGoldVideoDis = json.asDouble('vipGoldVideoDis');
    vipType = json.asInt('vipType');
    chatVipType = json.asInt('chatVipType');
    watched = json.asInt('watched');
    dynamicNum = json.asInt('dynamicNum');
    workNum = json.asInt('workNum');
    totalNum = json.asInt('totalNum');
    isInterest = json.asBool('isInterest');
    chatMsgNum = json.asInt('chatMsgNum');
    dynNum = json.asInt('dynNum');
    longVideoNum = json.asInt('longVideoNum');
    shortVideoNum = json.asInt('shortVideoNum');
    collectionNum = json.asInt('collectionNum');
    hasFansGroup = json.asInt('hasFansGroup');
    infoNum = json.asInt('infoNum');
    playlistNum = json.asInt('playlistNum');
    adId = json.asInt('adId');
    birthday = json.asString('birthday');
    adJump = json.asString('adJump');
    adImage = json.asString('adImage');
    height = json.asInt('height');
    weight = json.asInt('weight');
    prefer = json.asString('prefer');
    bodyShape = json.asString('bodyShape');
    emotion = json.asString('emotion');
    intention = json.asString('intention');
    newFans = json.asList<String>('newFans', null);
    fansGroupNum = json.asInt('fansGroupNum');
    fansMember = json.asBool('fansMember');
    age = json.asInt('age');
    modifyNum = json.asInt('modifyNum');
    contactInformation = json.asString('contactInformation');
    contactInformationWatchNum = json.asInt('contactInformationWatchNum');
    worksScore = json.asInt('worksScore');
    contactInformationNum = json.asInt('contactInformationNum');
    userPoints = json.asInt('userPoints');
    vipStatus = json.asInt('vipStatus');
    canDownloadNum = json.asInt('canDownloadNum');
  }

  static UserInfo toBean(Map<String, dynamic> json) => UserInfo.fromJson(json);
}
