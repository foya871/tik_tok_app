/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-03-24 23:54:32
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @Description: 
 * @FilePath: /tik_tok_app/lib/routes/pages.dart
 */

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_viewer/image_viewer_bindings.dart';
import 'package:tik_tok_app/components/image_viewer/image_viewer_page.dart';
import 'package:tik_tok_app/launch_page.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/views/adult_games/adult_games_controller.dart';
import 'package:tik_tok_app/views/adult_games/adult_games_page.dart';

import 'package:tik_tok_app/views/bills/binding.dart';
import 'package:tik_tok_app/views/bills/page.dart';
import 'package:tik_tok_app/views/blogger/collection_detail/collection_detail_binding.dart';
import 'package:tik_tok_app/views/blogger/collection_detail/collection_detail_page.dart';
import 'package:tik_tok_app/views/checkout_counter/binding.dart';
import 'package:tik_tok_app/views/checkout_counter/page.dart';
import 'package:tik_tok_app/views/comics_chpater_detail/bindings.dart';
import 'package:tik_tok_app/views/comics_chpater_detail/page.dart';
import 'package:tik_tok_app/views/comics_detail/bindings.dart';
import 'package:tik_tok_app/views/comics_detail/page.dart';
import 'package:tik_tok_app/views/comics_list/bindings.dart';
import 'package:tik_tok_app/views/comics_list/page.dart';
import 'package:tik_tok_app/views/community/release/community_release_page.dart';
import 'package:tik_tok_app/views/community/release/community_release_page_controller.dart';
import 'package:tik_tok_app/views/community/topic/topic_detail_page.dart';
import 'package:tik_tok_app/views/community/topic/topic_detail_page_controller.dart';
import 'package:tik_tok_app/views/douyin/dou_yin_page/dou_yin_page_bindings.dart';
import 'package:tik_tok_app/views/douyin/short_video_player/short_video_player_page.dart';
import 'package:tik_tok_app/views/douyin/short_video_player/short_video_player_page_bindings.dart';
import 'package:tik_tok_app/views/douyin/signin_page/points_detail/points_detail_controller.dart';
import 'package:tik_tok_app/views/douyin/signin_page/points_detail/points_detail_view.dart';
import 'package:tik_tok_app/views/douyin/signin_page/signin_page.dart';
import 'package:tik_tok_app/views/douyin/signin_page/signin_page_controller.dart';
import 'package:tik_tok_app/views/douyin/video_tag_list/video_tag_list_view.dart';
import 'package:tik_tok_app/views/fiction_chapter_read/bindings.dart';
import 'package:tik_tok_app/views/fiction_chapter_read/page.dart';
import 'package:tik_tok_app/views/group_chat/group_chat_controller.dart';
import 'package:tik_tok_app/views/group_chat/group_chat_page.dart';
import 'package:tik_tok_app/views/group_chat/red_envelopes_countdown_controller.dart';
import 'package:tik_tok_app/views/group_chat/red_revelopes_receive_recored/red_revelopes_receive_recored_controller.dart';
import 'package:tik_tok_app/views/group_chat/red_revelopes_receive_recored/red_revelopes_receive_recored_page.dart';
import 'package:tik_tok_app/views/main/main_bindings.dart';
import 'package:tik_tok_app/views/main/main_page.dart';
import 'package:tik_tok_app/views/meet/city_meet_controller.dart';
import 'package:tik_tok_app/views/meet/city_meet_page.dart';
import 'package:tik_tok_app/views/meet/city_select/city_select_controller.dart';
import 'package:tik_tok_app/views/meet/city_select/city_select_page.dart';
import 'package:tik_tok_app/views/meet/meet_detail/meet_detail_controller.dart';
import 'package:tik_tok_app/views/meet/meet_detail/meet_detail_page.dart';
import 'package:tik_tok_app/views/mine/agent/agent_page.dart';
import 'package:tik_tok_app/views/mine/agent/agent_rule_page.dart';
import 'package:tik_tok_app/views/mine/change_icon/change_icon_page.dart';
import 'package:tik_tok_app/views/mine/change_icon/change_icon_page_controller.dart';
import 'package:tik_tok_app/views/mine/following_fans/following_fans_page.dart';
import 'package:tik_tok_app/views/mine/invitation_record/invitation_record_page.dart';
import 'package:tik_tok_app/views/mine/login_register/register_controller.dart';
import 'package:tik_tok_app/views/mine/login_register/register_login_page.dart';
import 'package:tik_tok_app/views/mine/login_register/register_page.dart';
import 'package:tik_tok_app/views/mine/login_register/retrieve_account_page.dart';
import 'package:tik_tok_app/views/mine/message_center_detail/system_message_detail_page.dart';
import 'package:tik_tok_app/views/mine/message_center_detail/system_message_detail_page_controller.dart';
import 'package:tik_tok_app/views/mine/mine_works/details/my_works_community_detail_page.dart';
import 'package:tik_tok_app/views/mine/mine_works/details/my_works_video_detail_page.dart';
import 'package:tik_tok_app/views/mine/mine_works/my_works_community_page_controller.dart';
import 'package:tik_tok_app/views/mine/mine_works/my_works_page.dart';
import 'package:tik_tok_app/views/mine/mine_works/my_works_video_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_cache/my_cache_page.dart';
import 'package:tik_tok_app/views/mine/my_collection/my_collection_page.dart';
import 'package:tik_tok_app/views/mine/my_collection/my_favorites_picture_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_collection/my_favorites_short_video_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_contact/my_contact_page.dart';
import 'package:tik_tok_app/views/mine/my_earnings/my_earnings_details_page.dart';
import 'package:tik_tok_app/views/mine/my_earnings/my_earnings_details_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_earnings/my_earnings_page.dart';
import 'package:tik_tok_app/views/mine/my_earnings/my_earnings_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_follow/my_attention_page.dart';
import 'package:tik_tok_app/views/mine/my_follow/my_follow_page.dart';
import 'package:tik_tok_app/views/mine/my_micro_stamp/my_micro_stamp_page.dart';
import 'package:tik_tok_app/views/mine/my_micro_stamp/my_micro_stamp_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_purchase/my_buy_game_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_purchase/my_buy_meetuser_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_purchase/my_buy_onlinenudechat_page_controller.dart';
import 'package:tik_tok_app/views/mine/my_purchase/my_purchase_page.dart';
// import 'package:tik_tok_app/views/mine/my_posts/my_posts_page.dart';
import 'package:tik_tok_app/views/mine/my_watch_history/my_watch_history_page.dart';
import 'package:tik_tok_app/views/mine/my_watch_history/my_watch_video_history_page.dart';
import 'package:tik_tok_app/views/mine/my_watch_history/my_watch_video_history_page_controller.dart';
import 'package:tik_tok_app/views/mine/official_group/official_group_page.dart';
import 'package:tik_tok_app/views/mine/recharge_record/recharge_record_page.dart';
import 'package:tik_tok_app/views/mine/setting/setting_controller.dart';
import 'package:tik_tok_app/views/mine/setting/setting_page.dart';
import 'package:tik_tok_app/views/mine/sign_in/exchange_integral_record_list_page.dart';
import 'package:tik_tok_app/views/mine/user_edite_info/user_change_name/user_change_name_view.dart';
import 'package:tik_tok_app/views/mine/user_edite_info/user_edite_info_view.dart';
import 'package:tik_tok_app/views/mine/user_edite_info/user_edite_sign/user_edite_sign_view.dart';
import 'package:tik_tok_app/views/mine/user_main_page/user_main_page.dart';
// import 'package:tik_tok_app/views/mine/vip_wallet/vip_wallet_page.dart';
import 'package:tik_tok_app/views/mine/wacth_record/bindings/wacth_record_page_binding.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_page_tab.dart';
import 'package:tik_tok_app/views/mine/withdraw/withdraw_page.dart';
import 'package:tik_tok_app/views/my_group_chat/create_group_chat/create_group_chat_controller.dart';
import 'package:tik_tok_app/views/my_group_chat/create_group_chat/create_group_chat_page.dart';
import 'package:tik_tok_app/views/my_group_chat/my_group_chat_controller.dart';
import 'package:tik_tok_app/views/my_group_chat/my_group_chat_page.dart';
import 'package:tik_tok_app/views/nakedChat/detail/naked_chat_detail_controller.dart';
import 'package:tik_tok_app/views/nakedChat/detail/naked_chat_detail_page.dart';
import 'package:tik_tok_app/views/nakedChat/naked_chat_controller.dart';
import 'package:tik_tok_app/views/nakedChat/naked_chat_page.dart';
import 'package:tik_tok_app/views/no_signal/no_net_work_page.dart';
import 'package:tik_tok_app/views/no_signal/no_signal.dart';
import 'package:tik_tok_app/views/player/common_player_page.dart';
import 'package:tik_tok_app/views/portray_play/portray_detail_page_binding.dart';
import 'package:tik_tok_app/views/search/search_page.dart';
import 'package:tik_tok_app/views/search/search_result/search_result_page.dart';
import 'package:tik_tok_app/views/search/search_result/search_result_page_controller.dart';
import 'package:tik_tok_app/views/video_play/binding.dart';
import 'package:tik_tok_app/views/video_play/page.dart';
import 'package:tik_tok_app/views/video_station_more/binding.dart';
import 'package:tik_tok_app/views/video_station_more/page.dart';

import '../modules/long_video_module/meet/select_city/select_city_controller.dart';
import '../modules/long_video_module/meet/select_city/select_city_page.dart';
import '../views/live/live_play_page.dart';
import '../views/live/live_play_page_controller.dart';
import '../views/mine/agent/agent_page_controller.dart';
import '../views/mine/feedback/feedback_view.dart';
import '../views/mine/invitation_record/invitation_record_page_controller.dart';
import '../views/mine/login_register/register_login_page_controller.dart';
import '../views/mine/message_center/system_message_page.dart';
import '../views/mine/message_center/system_message_page_controller.dart';
import '../views/mine/message_information/message_comment_page.dart';
import '../views/mine/message_information/message_comment_page_controller.dart';
import '../views/mine/message_information/message_follow_page.dart';
import '../views/mine/message_information/message_follow_page_controller.dart';
import '../views/mine/message_information/message_information_page.dart';
import '../views/mine/message_information/message_information_page_controller.dart';
import '../views/mine/message_information/message_likesCollection_page_controller.dart';
import '../views/mine/message_information/message_likescollection_page.dart';
import '../views/mine/message_information/notice/message_notice_page.dart';
import '../views/mine/message_information/notice/message_notice_page_controller.dart';
import '../views/mine/mine_blogger_authentication/mine_authentication_page.dart';
import '../views/mine/mine_release/mine_release_page.dart';
import '../views/mine/mine_release/mine_release_page_controller.dart';
import '../views/mine/my_cache/my_cache_page_controller.dart';
import '../views/mine/my_collection/my_favorites_posts_page_controller.dart';
import '../views/mine/my_collection/my_favorites_video_page_controller.dart';
import '../views/mine/my_contact/my_contact_page_controller.dart';
// import '../views/mine/my_posts/my_posts_page_controller.dart';
import '../views/mine/my_watch_history/my_watch_history_page_controller.dart';
import '../views/mine/official_group/official_group_page_controller.dart';
import '../views/mine/recharge_record/recharge_record_page_controller.dart';
import '../views/mine/share/share_page.dart';
import '../views/mine/share/share_page_controller.dart';
import '../views/mine/user_edite_info/user_change_ad/user_change_ad_view.dart';
// import '../views/mine/vip_wallet/vip_page_controller.dart';
// import '../views/mine/vip_wallet/wallet_page_controller.dart';
import '../views/player/controllers/common_video_play_controller.dart';
import '../views/portray_play/portray_detail_page.dart';
import '../views/private_chat/private_chat_message_page.dart';
import '../views/private_chat/private_chat_message_page_controller.dart';
import '../views/search/douyin_hot/hot_search_rank_page.dart';

class Pages {
  Pages._();

  static final pages = [
    GetPage(name: Routes.noNetWork, page: () => const NoNetWorkPage()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),
    // GetPage(
    //   name: Routes.videoplay,
    //   page: () => const VideoPlayPage(),
    //   binding: BindingsBuilder(() {
    //     Get.lazyPut<VideoPlayController>(() => VideoPlayController());
    //   }),
    // ),
    GetPage(
      name: Routes.videoPlayByVideoId,
      page: () => VideoPlayByVideoIdPage(
          videoId: int.parse(Get.parameters['id'] ?? '0')),
      binding: VideoPlayByVideoIdBinding(),
      preventDuplicates: false,
    ),
    GetPage(
      name: Routes.search,
      page: () => SearchPage(),
      binding: BindingsBuilder(() {}),
    ),

    GetPage(
      name: Routes.douyin_hot,
      page: () => const HotSearchRankPage(),
      binding: DouYinPageBindings(),
    ),
    GetPage(
      name: Routes.pointsDetailPage,
      page: () => PointsDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PointsDetailController());
      }),
    ),
    GetPage(
      name: Routes.liveplay,
      page: () => const LivePlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LivePlayPageController>(() => LivePlayPageController());
      }),
    ),
    GetPage(
      name: Routes.searchresult,
      page: () => const SearchResultPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchResultPageController());
      }),
    ),
    GetPage(
      name: Routes.selectCity,
      page: () => const SelectCityPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SelectCityController());
      }),
    ),
    // GetPage(
    //   name: Routes.tagVideos,
    //   page: () => Container(),
    //   binding: BindingsBuilder(() {}),
    // ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),

    GetPage(
      name: Routes.portrayPlay,
      page: () => const PortrayDetailPage(),
      binding: PortrayDetailPageBindings(),
    ),
    // GetPage(
    //   name: Routes.videoListByTag,
    //   page: () => const VideoListByTagPage(),
    //   binding: VideoListByTagBindings(),
    // ),

    GetPage(
      name: Routes.shortvideoplayer,
      page: () => ShortVideoPlayerPage.local(key: UniqueKey()),
      binding: ShortVideoPlayerPageBindings(),
    ),
    GetPage(
      name: Routes.videoListOnStationId,
      page: () => VideoStationMorePage(
          stationId: int.parse(Get.parameters['stationId'] ?? '0')),
      binding: VideoStationMoreBinding(),
    ),
    GetPage(
      name: Routes.checkoutCounter,
      page: () => const CheckoutCounterPage(),
      binding: CheckoutCounterBinding(),
    ),
    GetPage(
      name: Routes.bills,
      page: () => const BillsPage(),
      binding: BillsBinding(),
    ),
    GetPage(
      name: Routes.pointsDetail,
      page: () => PointsDetailPage(),
    ),
    GetPage(
      name: Routes.comicsDetailByComicsId,
      page: () => ComicsDetailPage(
        comicsId: Get.arguments['comicsId'],
      ),
      binding: ComicsDetailBindings(),
      preventDuplicates: false,
    ),
    GetPage(
      name: Routes.comicsChapterDetailByChapterId,
      page: () => ComicsChapterDetailPage(
        chapterId: Get.arguments['chapterId'],
        comicsId: Get.arguments['comicsId'],
      ),
      binding: ComicsChapterDetailBindings(),
      preventDuplicates: false,
    ),

    GetPage(
      name: Routes.fictionChapterReadByChapterId,
      page: () => FictionChapterReadPage(
        chapterId: Get.arguments['chapterId'],
        fictionId: Get.arguments['fictionId'],
      ),
      binding: FictionChapterReadBindings(),
      preventDuplicates: false,
    ),
    ...find,
    ...community,
    ...mine,
    ...video,
  ];

  static final find = <GetPage>[
    GetPage(
      name: Routes.cityMeet,
      page: () => const CityMeetPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CityMeetController());
      }),
    ),
    GetPage(
      name: Routes.citySelect,
      page: () => const CitySelectPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CitySelectController());
      }),
    ),
    GetPage(
      name: Routes.meetUserDetail,
      page: () => const MeetDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MeetDetailController());
      }),
    ),
    GetPage(
      name: Routes.nakedChat,
      page: () => const NakedChatPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NakedChatController());
      }),
    ),
    GetPage(
      name: Routes.nakedChatDetail,
      page: () => const NakedChatDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NakedChatDetailController());
      }),
    ),
    GetPage(
      name: Routes.adultGames,
      page: () => const AdultGamesPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AdultGamesController());
      }),
    ),
    GetPage(
      name: Routes.myGroupChat,
      page: () => const MyGroupChatPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyGroupChatController());
      }),
    ),
    GetPage(
      name: Routes.createGroupChat,
      page: () => const CreateGroupChat(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CreateGroupChatController());
      }),
    ),
    GetPage(
      name: Routes.groupChat,
      page: () => const GroupChatPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RedEnvelopesCountdownController());
        Get.lazyPut(() => GroupChatController());
      }),
    ),
    GetPage(
      name: Routes.redRevelopesReceiveRecored,
      page: () => const RedRevelopesReceiveRecoredPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RedRevelopesReceiveRecoredController());
      }),
    ),
    GetPage(
      name: Routes.comicsList,
      page: () => const ComicsListPage(),
      binding: ComicsListPageBindings(),
    ),
  ];

  static final community = <GetPage>[
    GetPage(
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TopicDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.communityRelease,
      page: () => const CommunityReleasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityReleasePageController());
      }),
    ),
    GetPage(
      name: Routes.privatechatmessage,
      page: () => const PrivateChatMessagePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<PrivateChatMessagePageController>(
            () => PrivateChatMessagePageController());
      }),
    ),
  ];

  static final mine = <GetPage>[
    GetPage(
      name: Routes.login,
      page: () => const RegisterLoginPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RegisterLoginPageController());
      }),
    ),
    GetPage(
      name: Routes.register,
      page: () => const RegisterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RegisterController());
      }),
    ),
    // GetPage(
    //   name: Routes.vip,
    //   page: () => const VipWalletPage(),
    //   binding: BindingsBuilder(() {
    //     Get.lazyPut(() => VipPageController());
    //     Get.lazyPut(() => WalletPageController());
    //   }),
    // ),
    GetPage(
      name: Routes.rechargeRecord,
      page: () => const RechargeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RechargeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.myCollection,
      page: () => const MyCollectionPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyFavoritesPostsPageController());
        Get.lazyPut(() => MyFavoritesShortVideoPageController());
        Get.lazyPut(() => MyFavoritesVideoPageController());
        Get.lazyPut(() => MyFavoritesPicturePageController());
      }),
    ),
    GetPage(
      name: Routes.myPurchase,
      page: () => const MyPurchasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyBuyGamePageController());
        Get.lazyPut(() => MyBuyMeetUserPageController());
        Get.lazyPut(() => MyBuyOnlineNudeChatPageController());
      }),
    ),
    GetPage(
      name: Routes.myworkspage,
      page: () => const MyWorksPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyWorksVideoPageController());
        Get.lazyPut(() => MyWorksCommunityPageController());
      }),
    ),
    GetPage(
      name: Routes.myworksvideodetailpage,
      page: () => const MyWorksVideoDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyWorksVideoPageController());
        Get.lazyPut(() => MyWorksCommunityPageController());
      }),
    ),
    GetPage(
      name: Routes.myworkscommunitydetailpage,
      page: () => const MyWorksCommunityDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyWorksVideoPageController());
        Get.lazyPut(() => MyWorksCommunityPageController());
      }),
    ),

    GetPage(
      name: Routes.watchRecorder,
      page: () => WacthRecordTabPage(),
      binding: WacthRecordPageBinding(),
    ),
    GetPage(
      name: Routes.mineRelease,
      page: () => const MineReleasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MineReleasePageController());
      }),
    ),
    GetPage(
      name: Routes.followingFans,
      page: () => const FollowingFansPage(),
    ),
    GetPage(
      name: Routes.bloggerAuthentication,
      page: () => const MineBloggerAuthenticationPage(),
    ),
    GetPage(
      name: Routes.share,
      page: () => const SharePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SharePageController());
      }),
    ),
    GetPage(
      name: Routes.invitationRecord,
      page: () => const InvitationRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => InvitationRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.myContact,
      page: () => const MyContactPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyContactPageController());
      }),
    ),
    // GetPage(
    //   name: Routes.myPosts,
    //   page: () => const MyPostsPage(),
    //   binding: BindingsBuilder(() {
    //     Get.lazyPut(() => MyPostsPageController());
    //   }),
    // ),
    GetPage(
      name: Routes.myCache,
      page: () => const MyCachePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyCachePageController());
      }),
    ),
    GetPage(
      name: Routes.myWatchHistory,
      page: () => const MyWatchHistoryPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyWatchHistoryPageController());
      }),
    ),
    GetPage(
      name: Routes.messageCenterPage,
      page: () => const SystemMessagePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SystemMessagePageController());
      }),
    ),

    GetPage(
      name: Routes.messageCenterDetailPage,
      page: () => const SystemMessageDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SystemMessageDetailPageController());
      }),
    ),
    // GetPage(
    //   name: Routes.messageCenter,
    //   page: () => const MessageCenterPage(),
    //   binding: BindingsBuilder(() {
    //     Get.lazyPut(() => MessageCenterPageController());
    //   }),
    // ),
    GetPage(
      name: Routes.systemMessage,
      page: () => const SystemMessagePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SystemMessagePageController());
      }),
    ),
    GetPage(
      name: Routes.officialGroup,
      page: () => const OfficialGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => OfficialGroupController());
      }),
    ),
    GetPage(
      name: Routes.myMicroStamp,
      page: () => const MyMicroStampPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyMicroStampPageController());
      }),
    ),
    GetPage(
        name: Routes.signIn,
        page: () => Scaffold(
            appBar: AppBar(
              title: const Text('签到'),
            ),
            body: const SigninPage()),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => SigninPageController());
        })),

    GetPage(
      name: Routes.exchangeIntegralRecords,
      page: () => const ExchangeIntegralRecordListPage(),
    ),
    GetPage(
        name: Routes.setting,
        page: () => const SettingPage(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => SettingController());
        })),
    GetPage(
      name: Routes.retrieveAccount,
      page: () => const RetrieveAccountPage(),
    ),
    GetPage(
      name: Routes.withdraw,
      page: () => const WithdrawPage(),
    ),
    GetPage(
      name: Routes.myFollows,
      page: () => const MyFollowPage(),
    ),
    GetPage(
      name: Routes.myAttentions,
      page: () => const MyAttentionPage(),
    ),
    GetPage(
      name: Routes.userMainPage,
      page: () =>
          UserMainPage(userId: int.parse(Get.parameters['userId'] ?? '0')),
    ),
    GetPage(
      name: Routes.agent,
      page: () => const AgentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AgentPageController());
      }),
    ),
    GetPage(
      name: Routes.agentRule,
      page: () => const AgentRulePage(),
    ),
    GetPage(
      name: Routes.myEarnings,
      page: () => const MyEarningsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyEarningsPageController());
      }),
    ),
    GetPage(
      name: Routes.myEarningDetails,
      page: () => const MyEarningsDetailsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyEarningsDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.myEditeInfo,
      page: () => UserEditeInfoPage(),
    ),
    GetPage(
      name: Routes.myChangeName,
      page: () => UserChangeNamePage(),
    ),
    GetPage(
      name: Routes.myChangesign,
      page: () => UserEditeSignPage(),
    ),
    GetPage(
      name: Routes.feedback,
      page: () => const FeedbackPage(),
    ),
    GetPage(
      name: Routes.myChangeAdimg,
      page: () => UserChangeAdPage(),
    ),
    GetPage(
      name: Routes.minesmessageinformation,
      page: () => const MessageInformationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageInformationPageController>(
            () => MessageInformationPageController());
      }),
    ),
    GetPage(
      name: Routes.minesmessagelike,
      page: () => const MessageLikesCollectionPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageLikesCollectionPageController>(
            () => MessageLikesCollectionPageController());
      }),
    ),
    GetPage(
      name: Routes.minesmessagefollow,
      page: () => const MessageFollowPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageFollowPageController>(
            () => MessageFollowPageController());
      }),
    ),
    GetPage(
      name: Routes.minesmessagecomment,
      page: () => const MessageCommentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageCommentPageController>(
            () => MessageCommentPageController());
      }),
    ),
    GetPage(
      name: Routes.minesmessagesystemnotice,
      page: () => const MessageNoticePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageNoticePageController>(
            () => MessageNoticePageController());
      }),
    ),
    GetPage(
      name: Routes.mywatchvideohistory,
      page: () => const MyWatchVideoHistoryPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyWatchHistoryVideoPageController>(
            () => MyWatchHistoryVideoPageController());
      }),
    ),
    GetPage(
      name: Routes.changeicon,
      page: () => const ChangeIconPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ChangeIconPageController>(() => ChangeIconPageController());
      }),
    ),
  ];

  static final video = <GetPage>[
    GetPage(
        name: Routes.collectionDetail,
        page: () => const CollectionDetailPage(),
        binding: CollectionDetailBinding()),
    GetPage(
      name: Routes.videoTagList,
      page: () => VideoTagListPage(tagString: Get.arguments['tagStr'] ?? ''),
    ),
  ];
}
