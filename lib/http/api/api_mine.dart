part of 'api.dart';

extension ApiMine on _Api {
  ///用户注册||用户登陆
  ///[isRegister] true 注册   false 登陆
  Future<UserInfo?> userRegisterLogin({
    required isRegister,
    required String account,
    required String password,
  }) async {
    try {
      final response = await httpInstance.post(
        url: isRegister ? 'user/register' : 'user/account/login',
        body: {
          'account': account,
          'password': password,
        },
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///修改用户信息
  Future<UserInfo?> modifyUserInformation({
    String? logo,
    String? nickName,
    String? bgImg,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'user/modify/info',
        body: {
          "logo": logo,
          "nickName": nickName,
          'bgImg': bgImg,
        },
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///修改用户手机号码
  Future<bool> modifyUserPhoneNumber({
    required String contactInformation,
  }) async {
    try {
      await httpInstance.post(
        url: 'user/modify/contactInformation',
        body: {"contactInformation": contactInformation},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///会员卡和金币列表
  Future<VipGoldTypeModel?> getVipGoldCards() async {
    try {
      final response = await httpInstance.get(
        url: 'user/vip/card/list',
        complete: VipGoldTypeModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return null;
    }
  }

  ///获取充值记录
  ///[tranType] 2:VIP记录 3:金币记录
  Future<List<TranCellModel>> geRechargeRecordList({
    required int tranType,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get<TranCellModel>(
        url: 'tran/view/list',
        queryMap: {
          'tranType': tranType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: TranCellModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取我收藏的视频
  Future<List<VideoBaseModel>> getMyCollectionVideos({
    required int userId,
    required int videoMark,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'video/userFavorites',
        queryMap: {
          'userId': userId,
          "videoMark": videoMark,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取我收藏的帖子
  Future<List<CommunityModel>> getMyCollectionPosts({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'community/dynamic/userLikeList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///我的购买--视频
  Future<List<VideoBaseModel>> getMyPurchaseVideos({
    required int page,
    required int videoMark,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'video/userPurVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///我的购买--帖子
  Future<List<CommunityModel>> getMyPurchasePosts({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'community/dynamic/user/purList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///关注和粉丝列表
  ///[type] 1-关注 2-粉丝
  Future<List<FansFollowerModel>> getFollowersFans(
      {required int type, required int page, int pageSize = 20}) async {
    try {
      final response = await httpInstance.get(
          url: type == 1
              ? 'bloggerAttention/attentionBloggers'
              : 'bloggerAttention/fans',
          queryMap: {'page': page, 'pageSize': pageSize},
          complete: FansFollowerModel.fromJson);

      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///关注列表
  Future<List<FansFollowerModel>> getFollowers(
      {required int page, int pageSize = 20}) async {
    try {
      final response = await httpInstance.get(
          url: 'user/attentionList',
          queryMap: {'page': page, 'pageSize': pageSize},
          complete: FansFollowerModel.fromJson);

      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///粉丝列表
  Future<List<FansFollowerModel>> getFans(
      {required int page, int pageSize = 20}) async {
    try {
      final response = await httpInstance.get(
          url: 'user/fansList',
          queryMap: {'page': page, 'pageSize': pageSize},
          complete: FansFollowerModel.fromJson);

      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取我的观看记录--视频
  Future<List<VideoBaseModel>> getMyWatchHistoryVideos({
    required int page,
    int pageSize = 20,
    required int videoMark,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取我的观看记录--帖子
  Future<List<CommunityModel>> getMyWatchHistoryPosts({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'community/dynamic/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///删除我的观看记录--视频
  Future<bool> deleteMyWatchHistoryVideos() async {
    try {
      await httpInstance.get(url: 'video/clearBrowseRecord');
      return true;
    } catch (e) {
      return false;
    }
  }

  ///删除我的观看记录--帖子
  Future<bool> deleteMyWatchHistoryPosts() async {
    try {
      await httpInstance.post(url: 'community/dynamic/deleteBrowseRecord');
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取分享链接
  Future<GetShareLinkResp?> getSharedLinkByVideoId(int videoId) =>
      getSharedLink(videoId: videoId);
  Future<GetShareLinkResp?> getSharedLinkByDynamicId(int dynamicId) =>
      getSharedLink(dynamicId: dynamicId);
  Future<GetShareLinkResp?> getSharedLink(
      {int? videoId, int? dynamicId}) async {
    try {
      final resp = await httpInstance.get<GetShareLinkResp>(
        url: 'user/shared/link',
        complete: GetShareLinkResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 获取用户推广链接
  Future<GetPromotionResp?> getPromitions() async {
    try {
      final resp = await httpInstance.get<GetPromotionResp>(
        url: 'promotion/getPromotions',
        complete: GetPromotionResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///用户推广记录
  Future<List<ShareRecordModel>> getShareRecordList({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get<ShareRecordModel>(
        url: 'user/getUserProcess',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ShareRecordModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///加群开车
  Future<List<OfficialGroupModel>> getOfficialGroup() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/group/list',
        complete: OfficialGroupModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///永久网址
  Future<List<PermanentAddressModel>> getPermanentAddress() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/getPermanentAddress',
        complete: PermanentAddressModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///===========================================

  Future<List<MineMessageModel>?> getMineMessageList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<MineMessageModel>(
        url: 'information/user/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: MineMessageModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户收藏视频
  Future<List<VideoBaseModel>?> getUserFavoritesList({
    required int page,
    required int pageSize,
    required int videoMark, //1-长视频 2-短视频
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/likeList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户收藏资源
  Future<List<ResourceModel>?> getUserFavoritesResourceList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ResourceModel>(
        url: 'resource/userLikeList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ResourceModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户观看视频
  Future<List<VideoBaseModel>?> getBrowseRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //清理用户观看/收藏/购买/下载记录
  Future<bool> clearUserRecord({
    required int type,
    required List<int> videoIds,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'video/clearUserRecord',
        body: {
          'type': type, //清理类型:1-观看2-收藏3-购买4-下载
          'videoIds': videoIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //删除资源
  Future<bool> clearUserResource({
    required List<int> resourceIds,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'resource/delLike',
        body: {
          'resourceIds': resourceIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 个人主页视频查询_精选、up主推荐、合集或者粉丝专属
  Future<List<VideoBaseModel>?> queryPersonVideoByType({
    required int userId,
    required int videoStatus, //视频状态(前端第一次默认传2已成功的)
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'video/queryPersonVideoByType',
        queryMap: {
          'userId': userId,
          'videoStatus': videoStatus,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return null;
    }
  }

  ///我邀请的人
  Future<List<SpreadUserModel>?> fecthSpreadUserList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<SpreadUserModel>(
        url: 'user/getUserProcess',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SpreadUserModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///动态收益
  Future<List<ProfitDynamicItemModel>?> fecthSpreadDynamiProfitList({
    required int page,
    required int pageSize,
    required int incomeType,
  }) async {
    try {
      final resp = await httpInstance.get<ProfitDynamicItemModel>(
        url: 'user/income',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          "incomeType": incomeType,
        },
        complete: ProfitDynamicItemModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///用户收益统计
  Future<ProfitTotalModel?> fecthSpreadTotalData() async {
    try {
      final resp = await httpInstance.get<ProfitTotalModel>(
        url: 'user/incomeStat',
        complete: ProfitTotalModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///帖子收益详情
  Future<List<BuyDynamic>?> getBuyDynamicDetails(
      {required int page, required int dynamicId}) async {
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/user/purDetails',
        queryMap: {
          'page': page,
          'pageSize': 20,
          'dynamicId': dynamicId,
        },
        complete: BuyDynamic.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return null;
    }
  }

  ///视频收益详情
  Future<List<BuyDynamic>?> getBuyVideoDetails(
      {required int page, required int videoId, required int videoMark}) async {
    try {
      final response = await httpInstance.get(
        url: 'video/getPurVideoRecordByVideoId',
        queryMap: {
          'page': page,
          'pageSize': 20,
          'videoId': videoId,
          'videoMark': videoMark,
        },
        complete: BuyDynamic.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户收藏的合集
  Future<List<BloggerVideoCollectionModel>?> getUserFavoritesCollectList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BloggerVideoCollectionModel>(
        url: 'bloggerCollection/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: BloggerVideoCollectionModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //删除审核未通过的视频
  Future<bool> delCheckVideo({
    required List<int> videoId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'video/delAuditFailVideo',
        body: {
          'videoId': videoId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //删除审核未通过的G圈
  Future<bool> delCheckCommunity({required List<int> dynamicIds}) async {
    try {
      await httpInstance.post(
        url: 'community/dynamic/del',
        body: {
          'dynamicIds': dynamicIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //粉丝团购买列表
  Future<List<FansClubModel>?> getBuyFansClubDataList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<FansClubModel>(
        url: 'bloggerFansGroup/getMyJoinList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: FansClubModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取提现配置
  Future<List<WithdrawConfigModel>> getWithdrawalConfig() async {
    try {
      List<WithdrawConfigModel>? response = await httpInstance.get(
        url: "wd/config",
        complete: WithdrawConfigModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///申请提现
  ///[payType]提现方式 (0-余额; 1-支付宝; 2-微信; 3-云闪付)
  ///[purType]提现货币类型 (1-余额; 2-金币)
  Future<bool> applyWithdrawal({
    required String money,
    required String receiptName,
    required String accountNo,
    required int payType,
    required int purType,
  }) async {
    try {
      await httpInstance.post(
        url: "wd/apply",
        body: {
          "accountNo": accountNo,
          "money": money,
          "payType": payType,
          "purType": purType,
          "receiptName": receiptName
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> exchange({
    required int satisfyType,
  }) async {
    try {
      await httpInstance.post(
        url: "user/satisfy/exchange",
        body: {
          "satisfyType": satisfyType,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<ExchangeModel>?> getExchangeRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ExchangeModel>(
        url: 'user/satisfy/exRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ExchangeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<AgentDataModel?> getAgentData() async {
    try {
      final resp = await httpInstance.get(
        url: "user/proxy/data",
        complete: AgentDataModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取用户收益数据
  Future<List<EaringsModel>> getUserEaringsData({
    required int incomeType,
    required int page,
    int pageSize = 20,
    DateTime? date,
  }) async {
    Map<String, dynamic> queryMap = {
      'incomeType': incomeType,
      'page': page,
      'pageSize': pageSize,
    };
    if (date != null) {
      queryMap['date'] = date;
    }

    try {
      final resp = await httpInstance.get(
        url: "user/income",
        queryMap: queryMap,
        complete: AgentDataModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取视频收益详情
  Future<List<EaringsDetaillsModel>> getVideoEarningsData({
    required int videoId,
    required int page,
    int pageSize = 20,
    DateTime? date,
  }) async {
    Map<String, dynamic> queryMap = {
      'videoId': videoId,
      'page': page,
      'pageSize': pageSize,
    };
    if (date != null) {
      queryMap['date'] = date;
    }

    try {
      final resp = await httpInstance.get(
        url: "video/purDetails",
        queryMap: queryMap,
        complete: EaringsDetaillsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取合集收益详情
  Future<List<EaringsDetaillsModel>> getCollectionEarningsData({
    required int choiceId,
    required int page,
    int pageSize = 20,
    DateTime? date,
  }) async {
    Map<String, dynamic> queryMap = {
      'choiceId': choiceId,
      'page': page,
      'pageSize': pageSize,
    };
    if (date != null) {
      queryMap['date'] = date;
    }

    try {
      final resp = await httpInstance.get(
        url: "video/choice/purDetails",
        queryMap: queryMap,
        complete: EaringsDetaillsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取动态收益详情
  Future<List<EaringsDetaillsModel>> getDynamicEarningsData({
    required int dynamicId,
    required int page,
    int pageSize = 20,
    DateTime? date,
  }) async {
    Map<String, dynamic> queryMap = {
      'dynamicId': dynamicId,
      'page': page,
      'pageSize': pageSize,
    };
    if (date != null) {
      queryMap['date'] = date;
    }

    try {
      final resp = await httpInstance.get(
        url: "community/dynamic/purDetails",
        queryMap: queryMap,
        complete: EaringsDetaillsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  // 查询用户签到信息
  Future<UserSignInModel?> getUserSignIn() async {
    try {
      final resp = await httpInstance.get<UserSignInModel>(
          url: "signIn/getUserSignIn",
          requestEntireModel: true,
          complete: UserSignInModel.fromMap);
      logger.i(resp);
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 查询福利任务信息
  Future<MissionTasks?> getMissionTaskInfo() async {
    try {
      final resp = await httpInstance.get<MissionTasks>(
          url: "signIn/queryMissionTaskInfo",
          requestEntireModel: true,
          complete: MissionTasks.fromMap);
      logger.i(resp);
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 用户签到
  Future<bool> userSignInCheckIn() async {
    try {
      await httpInstance.post<Map>(url: "signIn/checkin", body: {});
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  // 积分领取
  Future<bool> userReceiveIntegral(int id) async {
    try {
      await httpInstance.post(url: "signIn/receiveIntegral", body: {"id": id});
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  // 积分兑换
  Future<bool> integralExchange(int prizeId) async {
    try {
      await httpInstance
          .post(url: "signIn/exchange", body: {"prizeId": prizeId});
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  // 获取签到规则
  Future<List<SignInRuleModel>?> getSignInRules() async {
    try {
      final rules = await httpInstance.get(
          url: "signIn/querySignInIntegralRules",
          complete: SignInRuleModel.fromMap);
      return rules;
    } catch (e) {
      return null;
    }
  }

  // 获取积分兑换记录
  Future<List<ExchangeIntegralRecordModel>?> getExchangeIntegralRecords(
      int pageIndex) async {
    try {
      final rules = await httpInstance.get(
          url: "signIn/queryExchangeIntegralRecords",
          queryMap: {"page": pageIndex, "pageSize": 10},
          complete: ExchangeIntegralRecordModel.fromMap);
      return rules;
    } catch (e) {
      return null;
    }
  }

  ///获取消息通知内容
  Future<List<MessageNoticeContentModel>> getMessageContents(
      {int? informationType, required int page}) async {
    try {
      List<MessageNoticeContentModel> resp = await httpInstance.get(
          url: "information/user/notice",
          queryMap: {
            "informationType": informationType,
            "page": page,
            "pageSize": 20,
          },
          complete: MessageNoticeContentModel.fromJson);
      return resp;
    } catch (_) {
      return [];
    }
  }

  ///删除某个聊天
  Future<bool> deleteItem(int toUserId) async {
    try {
      final resp = await httpInstance.post(url: "privateChat/delChat", body: {
        "toUserId": toUserId,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  ///获取聊天列表
  Future<List<ChatListMessageModel>> getChatList({
    required int page,
  }) async {
    try {
      List<ChatListMessageModel> resp =
          await httpInstance.get<ChatListMessageModel>(
        url: 'privateChat/chatList',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: ChatListMessageModel.fromJson,
      );
      return resp;
    } catch (e) {
      return [];
    }
  }

  ///用户点赞视频列表
  Future<List<VideoBaseModel>> getLikeVideoList({
    required int page,
    required int videoMark,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/likeList',
        queryMap: {
          'page': page,
          'pageSize': 20,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///用户观看的历史视频列表
  Future<List<VideoBaseModel>> getHistoryVideoList() async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/listVideoHistory',
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///用户作品视频列表
  Future<List<VideoBaseModel>> getWorksVideoList({
    required int page,
    required int userId,
    required int videoStatus, //1-审核中 2-审核通过 3-审核失败或不通过 4-下架
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryPersonVideoByType',
        queryMap: {
          'page': page,
          'pageSize': 20,
          'userId': userId,
          'videoStatus': videoStatus,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///用户收藏的图集列表
  Future<List<PictureCellModel>> getPictureList({
    required int page,
  }) async {
    try {
      final resp = await httpInstance.get<PictureCellModel>(
        url: 'portray/favoritePictureList',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: PictureCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///我的喜欢--帖子
  Future<List<CommunityModel>> getCommunityLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<CommunityModel> response = await httpInstance.get(
          url: 'community/dynamic/person/likelist',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: CommunityModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  ///用户作品帖子列表
  Future<List<CommunityModel>> getWorksCommunityList({
    required int page,
    required int userId,
    required int status, //1-审核中 2-审核通过 3-审核失败或不通过 4-下架
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/person/list',
        queryMap: {
          'page': page,
          'pageSize': 20,
          'userId': userId,
          'status': status,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///我的购买--约炮
  Future<List<MeetUserListModel>> getBuyHookList({
    required int page,
    int pageSize = 20,
    required int meetType,
  }) async {
    try {
      List<MeetUserListModel> response = await httpInstance.get(
          url: 'user/meet/userUnLockList',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
            'meetType': meetType,
          },
          complete: MeetUserListModel.fromMap);
      return response;
    } catch (e) {
      return [];
    }
  }
}
