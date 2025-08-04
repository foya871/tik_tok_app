import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/classify/classify_models.dart';
import 'package:tik_tok_app/model/lives_model.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/services/app_service.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/views/search/search_result/search_result_page_controller.dart';

import '../views/douyin/short_video_player/common/popup/short_share_dialog.dart';

const String videoPlayByVideoIdBasePath = '/video/play/by/';

const String comicsDetailByComicsIdPageBasePath = '/comics-detail/by/';
const String comicsChapterDetailByChapterIdPageBasePath =
    '/comics-chapter-detail/by/';

const String fictionChapterReadByChapterIdPageBasePath =
    '/fiction-chapter-read/by/';

abstract class Routes {
  Routes._();

  static const noNetWork = '/no_net_work';
  static const noSignal = '/no_signal';
  static const main = '/home';
  static const launch = '/launch';

  static const contentWh = '/content/wh';
  static const rank = '/rank';

  static const portrayPlay = '/portray/play'; // 写真详情
  static const search = '/search';
  static const douyin_hot = '/douyin_hot';
  static const searchresult = '/searchresult';
  static const searchuserresult = '/searchuserresult';

  static const allTags = '/allTags'; // 全部标签
  // static const tagVideos = '/tagVideos';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';

  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const addlitevideos = '/addlitevideos';
  static const choosetags = "/choosetags";
  static const addliteVideoRule = "/addliteVideoRule";

  static const profitmain = "/profitmain";
  static const imageviewer = '/imageviewer';

  ///直播
  static const liveplay = '/liveplay';

  ///私聊
  static const privatechatmessage = '/privatechatmessage';

  ///community
  static const communityDetail = "/community/communityDetail";
  static const communityRelease = "/community/communityRelease";
  static const topicDetail = "/community/topicDetail";
  static const communityCreateChoice = "/community/communityCreateChoice";
  static const communityCreateSerial = "/community/communityCreateSerial";

  ///engagement
  static const engagementDetail = '/engagement/engagementDetail';
  static const engagementStationMorePage =
      '/engagement/engagementStationMorePage';

  static const shortvideoplayer = '/shortvideoplayer';
  static const douyin = '/douyin';

  static const welfare = '/welfare';

  static const adultGameStrategy = '/adult/game/strategy';

  static const adultGameListByCollection = '/adult/game/list/by/collection';

  static const adultGameDetail = '/adult/game/detail';

  static const adultGameSearchResult = '/adult/game/search/result';

  static const audltGameSearchHot = '/audlt/game/search/hot';

  //comics
  static const bookshelf = '/bookshelf';

  //feedback
  static const feedback = '/feedback';

  // 抖音
  static const douYin = '/douyin';
  static const pointsDetail = '/douyin/pointsDetail'; //积分记录
  static const signin = '/signin';
  static const pointsDetailPage = '/signin/pointsDetailPage';

  ///活动
  static const activity = '/activity';
  static const activityMy = '/activity/my';
  static const activityDetail = '/activity/details';
  static const activityPlayer = '/activity/player';
  // ==> videoTagList
  // static const videoListByTag = '/video/list/by/tag';

  ///>>>>>>>>>>>>>>>>>>>>>>>>>>>mine>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  static const login = '/mine/login'; //登录注册
  static const register = '/mine/register'; //登录注册
  static const userCenter = '/mine/user_center'; //用户中心
  // static const vip = '/mine/vip'; //会员
  static const rechargeRecord = '/mine/recharge_record'; //VIP充值记录
  static const myCollection = '/mine/my_collection'; //我的收藏
  static const myPurchase = '/mine/my_purchase'; //我的购买
  static const watchRecorder = '/mine/watch_recorder';
  static const mineRelease = '/mine/mine_release'; //我的发布
  static const followingFans = '/mine/following_fans'; //粉丝/关注
  static const share = '/mine/share'; //分享邀请
  static const invitationRecord = '/mine/invitation_record'; //邀请记录
  static const myContact = '/mine/my_contact'; //我的联系方式
  static const myPosts = '/mine/my_posts'; //我的帖子
  static const myCache = '/mine/my_cache'; //我的缓存
  static const myWatchHistory = '/mine/my_watch_history'; //观看记录
  static const messageCenter = '/mine/message_center'; //消息中心
  static const systemMessage = '/mine/system_message'; //系统消息
  static const messageCenterPage = '/mine/MessageCenterPage'; //消息中心
  static const myMicroStamp = '/mine/myMicroStamp'; //官方群
  static const mywatchvideohistory = '/mine/mywatchvideohistory'; //视频观看记录
  static const myworkspage = '/mine/myworkspage'; //我的作品
  static const myworksvideodetailpage =
      '/mine/myworksvideodetailpage'; //我的作品视频详情
  static const myworkscommunitydetailpage =
      '/mine/myworkscommunitydetailpage'; //我的作品帖子详情

  static const messageCenterDetailPage = '/mine/messageCenterDetailPage'; //消息中心
  static const officialGroup = '/mine/official_group'; //官方群
  static const bloggerAuthentication = '/mine/blogger_authentication'; //博主认证
  static const signIn = "/mine/sign_in"; // 签到
  static const exchangeIntegralRecords =
      "/mine/exchange_integral_records"; // 兑换积分记录
  static const setting = '/mine/setting'; // 设置
  static const retrieveAccount = '/mine/retrieve_account'; // 找回账号
  static const withdraw = '/mine/withdraw'; // 提现
  static const myFollows = '/mine/my_follows'; // 我的粉丝
  static const myAttentions = '/mine/my_attentions'; // 我的关注
  static const agent = '/mine/agent'; // 代理赚钱
  static const agentRule = '/mine/agent_rule'; // 代理规则
  static const myEarnings = '/mine/my_earnings'; // 我的收益
  static const myEarningDetails = '/mine/my_earning_details'; // 我的收益详情
  static const mytest = '/mine/my_test'; //
  static const myEditeInfo = '/mine/my_edite_info'; //
  static const myChangeName = '/mine/my_change_name'; //
  static const myChangesign = '/mine/my_change_sign'; //
  static const myChangeAdimg = '/mine/my_change_adimg'; //
  static const minesmessageinformation = '/mine/minesmessageinformation';
  static const minesmessagelike = '/mine/minesmessagelike';
  static const minesmessagefollow = '/mine/minesmessagefollow';
  static const minesmessagecomment = '/mine/minesmessagecomment';
  static const minesmessagesystemnotice = '/mine/minesmessagesystemnotice';
  static const bills = '/bills'; // 账单
  static const changeicon = '/mine/changeicon'; //切换桌面图标
  ///<<<<<<<<<<<<<<<<<<<<<<<<<<mine<<<<<<<<<<<<<<<<<<<<<<<<<<<<

  /// 视频播放
  // static const videoPlayByVideoId = '/video/play/by/vodeoId';
  static const videoPlayByVideoId = '$videoPlayByVideoIdBasePath/:id';

  /// 视频列表 按频道id
  static const videoListOnStationId = '/video/list/on/stationId';

  /// 视频标签列表
  static const videoTagList = '/video/tag/list';

  ///用户主页
  static const userMainPage = '/user/mainPage';

  ///合集详情
  static const collectionDetail = '/collection/detail';

  ///<<<<<<<<<<<<<<<<<<<<<<<<<<up<<<<<<<<<<<<<<<<<<<<<<<<<<<<
  static const dailyFeature = '/up/featured/dailyFeatured';
  static const hotBlogger = '/up/featured/hotBlogger';
  static const hotVideo = '/up/featured/hotVideo';

  ///<<<<<<<<<<<<<<<<<<<<<<<<<<发现<<<<<<<<<<<<<<<<<<<<<<<<<<<<

  /// 同城约炮
  static const cityMeet = '/find/cityMeet';

  /// 同城选择城市
  static const selectCity = '/video/meet/selectCity';

  static const citySelect = '/find/citySelect'; // 城市选择
  /// 收银台
  static const checkoutCounter = '/checkout/counter';
  static const meetUserDetail = '/find/meetUserDetail'; // 同城约炮用户详情
  static const nakedChat = '/find/nakedChat'; // 在线裸聊
  static const nakedChatDetail = '/find/nakedChatDetail'; // 裸聊用户详情
  static const adultGames = '/find/adultGames'; // 成人游戏
  static const myGroupChat = '/find/myGroupChat'; // 我的群聊
  static const createGroupChat = '/find/createGroupChat'; // 创建群聊
  static const groupChat = '/find/groupChat'; // 群聊
  static const redRevelopesReceiveRecored =
      '/find/redRevelopesReceiveRecored'; // 领取红包记录

  static const comicsList = '/comics/list'; // 漫画列表

  static const comicsDetailByComicsId =
      '$comicsDetailByComicsIdPageBasePath/:comicsId';

  static const comicsChapterDetailByChapterId =
      '$comicsChapterDetailByChapterIdPageBasePath/:comicsId/:chapterId';

  static const fictionChapterReadByChapterId =
      '$fictionChapterReadByChapterIdPageBasePath/:fictionId/:chapterId';
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome() => offNamed(Routes.main);

  toPortrayPlay({required int portrayPicId}) => toNamed(
        Routes.portrayPlay,
        parameters: {
          'portrayPicId': portrayPicId.toString(),
        },
      );

  toComonVideoPlay({required String url, double? asp}) =>
      toNamed(Routes.commonplayer,
          arguments: url,
          parameters: asp != null ? {'asp': asp.toString()} : null);

  ///去搜索页面
  ///[classifyId] 分类id
  ///[videoType] 视频类型 1:长视频 2:短视频
  toSearchPage() => toNamed(Routes.search);

  toAiHome() => jump2Ai();

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toShortVideoPlay(List<VideoBaseModel> items, {int? initVideoId}) => toNamed(
        Routes.shortvideoplayer,
        arguments: {'videos': items, 'initVideoId': initVideoId},
      );

  toCollectionDetail({required int choiceId}) => toNamed(
        Routes.collectionDetail,
        arguments: {"choiceId": choiceId},
      );

  toCommunityDetail({required int dynamicId}) => toNamed(
        Routes.communityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toEngagementDetail({required int meetUserId}) => toNamed(
        Routes.engagementDetail,
        parameters: {
          'meetUserId': '$meetUserId',
        },
      );

  toEngagementStationMore(
          {required int stationId, required String stationName}) =>
      toNamed(
        Routes.engagementStationMorePage,
        parameters: {
          'stationId': '$stationId',
          'stationName': stationName,
        },
      );

  toGameDetail(int id) => toNamed(
        Routes.adultGameDetail,
        parameters: {
          "id": id.toString(),
        },
      );

  toAdultGameSearchResultByWord(String word) => toNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toSearchResult(String word) {
    if (Get.isRegistered<SearchResultPageController>()) {
      final vc = Get.find<SearchResultPageController>();
      until((route) =>
          (route.settings.name ?? '').startsWith(Routes.searchresult));
      vc.updateUI(word);
      return;
    }
    toNamed(
      Routes.searchresult,
      arguments: {'keyWord': word},
    );
  }

  toAdultGameSearchResultByWordReplace(String word) => offNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toActivityDetail(int activityId) =>
      toNamed(Routes.activityDetail, arguments: {'activityId': activityId});

  toRank(ClassifyModel classify, ShiPinRankType rankType) => toNamed(
        Routes.rank,
        arguments: {'classify': classify, 'rankType': rankType},
      );

  //  ==> toVideoTagList
  // toTagVideos(TagsModel tag, {ClassifyModel? classify, bool? short}) =>
  //     toNamed(Routes.tagVideos, arguments: {
  //       'tag': tag,
  //       'classify': classify,
  //       'short': short,
  //     });
  //  ==> toVideoTagList
  // toVideoListByTag({required String tagTitle, bool isShort = false}) => toNamed(
  //       Routes.videoListByTag,
  //       arguments: {'tagTitle': tagTitle, 'isShort': isShort},
  //     );

  ///>>>>>>>>>>>>>>>>>>>>>>>>>>>mine>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  ///去会员界面
  // toVip() => toNamed(Routes.vip, arguments: {'tabIndex': 0});

  // ///去钱包界面
  // toWallet() => toNamed(Routes.vip, arguments: {'tabIndex': 1});

  /// 收银台
  _toCheckoutCounter(
      {required int tabIndex,
      Jump2VipPageReportFromPositionType? distinguishType,
      int? type}) {
    if (distinguishType != null) {
      Api.reportJump2VipPage(distinguishType: distinguishType, type: type);
    }

    return toNamed(Routes.checkoutCounter,
        parameters: {'tabIndex': tabIndex.toString()});
  }

  /// 去会员中心
  toVip({Jump2VipPageReportFromPositionType? fromPosition}) =>
      _toCheckoutCounter(tabIndex: 0, distinguishType: fromPosition, type: 1);

  /// 去钱包中心
  toWallet({Jump2VipPageReportFromPositionType? fromPosition}) =>
      _toCheckoutCounter(tabIndex: 1, distinguishType: fromPosition, type: 2);

  ///充值记录
  ///[type] 2:vip  3:金币
  toRechargeRecord({required int type}) =>
      toNamed(Routes.rechargeRecord, arguments: {'type': type});

  toShare() => ShortShareDialog(null).show();

  ///<<<<<<<<<<<<<<<<<<<<<<<<<<mine<<<<<<<<<<<<<<<<<<<<<<<<<<<<

  /// 视频播放
  toVideoPlayByVideoId({
    required int videoId,
  }) {
    String page = '$videoPlayByVideoIdBasePath$videoId';
    bool predicate(route) {
      return route.settings.name == null
          ? true
          : !route.settings.name.startsWith(videoPlayByVideoIdBasePath);
    }

    return offNamedUntil(
      // Routes.videoPlayByVideoId,
      page,
      predicate,
      parameters: {'videoId': videoId.toString()},
    );
  }

  ///直播
  toLivePlay(Girls model) => toNamed(Routes.liveplay, arguments: model);

  /// 视频列表 按频道id
  toVideoStationMore(
          {required int stationId,
          required String stationName,
          required int stationVideoMark}) =>
      toNamed(
        Routes.videoListOnStationId,
        parameters: {
          'stationId': stationId.toString(),
          'stationName': stationName,
          'stationVideoMark': stationVideoMark.toString(),
        },
      );

  /// 去用户主页
  toUserPage({required int userId}) =>
      toNamed(Routes.userMainPage, parameters: {'userId': '$userId'});

  /// 去话题详情页面
  toTopicDetail({required String topicId}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'topicId': topicId,
        },
      );

  ///私聊
  toPrivateChatMessage(
          {required String logo, required String name, required int userid}) =>
      toNamed(Routes.privatechatmessage, arguments: {
        'logo': logo,
        'name': name,
        'userid': userid,
      });

  /// 楼凤详情
  toMeetDetail({required int meetUserId}) {
    toNamed(Routes.meetUserDetail, arguments: {
      "meetUserId": meetUserId,
    });
  }

  /// 裸聊用户详情
  toNakedChatDetail({required int meetUserId}) {
    toNamed(Routes.nakedChatDetail, arguments: {
      "meetUserId": meetUserId,
    });
  }

  /// 裸聊用户详情
  toFeedback({required int videoId}) {
    toNamed(Routes.feedback, arguments: {
      "videoId": videoId,
    });
  }

  // 有type会更快打开页面
  toCommunityDetailById(int dynamicId, {CommunityType? dynamicType}) => toNamed(
        Routes.communityDetail,
        arguments: {'dynamicId': dynamicId, 'dynamicType': dynamicType},
      );

  /// 视频标签列表 传标签名称
  toVideoTagList({required String tagStr}) => toNamed(
        Routes.videoTagList,
        arguments: {'tagStr': tagStr},
      );

  /// 进入聊天室
  toGroupChat({
    required int roomId,
    required String roomName,
    required int groupOwnerId,
  }) {
    toNamed(Routes.groupChat, arguments: {
      "roomId": roomId,
      "roomName": roomName,
      "groupOwnerId": groupOwnerId
    });
  }

  toComicsDetailByComicsId(int comicsId) {
    String page = '$comicsDetailByComicsIdPageBasePath$comicsId';
    bool predicate(route) {
      return route.settings.name == null
          ? true
          : !route.settings.name.startsWith(comicsDetailByComicsIdPageBasePath);
    }

    return offNamedUntil(page, predicate, arguments: {'comicsId': comicsId});
  }

  toComicsChapterDetailByChapterId(
      {required int comicsId, required int chapterId}) {
    String page =
        '$comicsChapterDetailByChapterIdPageBasePath$comicsId/$chapterId';
    bool predicate(route) {
      return route.settings.name == null
          ? false
          : !route.settings.name
              .startsWith(comicsChapterDetailByChapterIdPageBasePath);
    }

    return offNamedUntil(page, predicate,
        arguments: {'comicsId': comicsId, 'chapterId': chapterId});
  }

  toFictionChapterReadByChapterId(
      {required int fictionId, required int chapterId}) {
    String page =
        '$fictionChapterReadByChapterIdPageBasePath$fictionId/$chapterId';
    bool predicate(route) {
      return route.settings.name == null
          ? false
          : !route.settings.name
              .startsWith(fictionChapterReadByChapterIdPageBasePath);
    }

    return offNamedUntil(page, predicate,
        arguments: {'fictionId': fictionId, 'chapterId': chapterId});
  }
}
