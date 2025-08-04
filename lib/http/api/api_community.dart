part of 'api.dart';

extension ApiCommunity on _Api {
  ///获取商品分类列表
  Future<List<CommodityClassifyModel>> getMallClassifyLists() async {
    try {
      final response = await httpInstance.get(
        url: 'mall/classify/list',
        complete: CommodityClassifyModel.fromJson,
      );

      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///商品浏览记录
  Future<List<ProductModel>?> getRecordProductList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ProductModel>(
        url: 'product/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ProductModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> getRecordVideoList({
    required int page,
    required int pageSize,
    required int videoMark,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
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
      return null;
    }
  }

  Future<List<PictureCellModel>?> getRecordPortrayList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<PictureCellModel>(
        url: 'portray/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///小说浏览记录
  Future<List<FictionBase>?> getRecordFictionList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<FictionBase>(
        url: 'fiction/base/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: FictionBase.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///内涵图浏览记录
  Future<List<ConnotationModel>?> getRecordConnotationList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ConnotationModel>(
        url: 'connotation/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ConnotationModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///笔记浏览记录
  Future<List<CommunityModel>?> getRecordCommunityList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取我发布的商品
  ///获取社区列表
  Future<List<CommodityModel>> getMyCommodityList({
    required String id,
    required int page,
    int pageSize = 20,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'id': id
    };
    try {
      final response = await httpInstance.get(
        url: 'mall/commodity/personalList',
        queryMap: request,
        complete: CommodityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<CommodityModel>> getCommodityList({
    required String id,
    required int page,
    int pageSize = 20,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'id': id
    };
    try {
      final response = await httpInstance.get(
        url: 'mall/commodity/list',
        queryMap: request,
        complete: CommodityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<bool> modifyCommodity({
    required String classifyId,
    required String commodityDesc,
    required int commodityId,
    required double price,
    required List<String> images,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "mall/commodity/edit",
        body: {
          "classifyId": classifyId,
          "commodityDesc": commodityDesc,
          "price": price,
          "images": images,
          "commodityId": commodityId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool?> deleteCommodity(int commodityId) async {
    try {
      await httpInstance.post(url: 'mall/commodity/del', body: {
        'commodityId': commodityId,
      });
      return true;
    } catch (e) {
      return null;
    }
  }

  Future<List<CollectionCellModel>> getCommunityChoiceList({
    required String userId,
    required int page,
    int pageSize = 20,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'userId': userId
    };
    try {
      final response = await httpInstance.get(
        url: 'video/choice/list',
        queryMap: request,
        complete: CollectionCellModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取社区列表
  ///[type] 1-精选 2-最新 3-最热
  Future<List<CommunityModel>> getCommunityDynamicLists({
    required String id,
    required int page,
    int pageSize = 20,
    int type = 1,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'type': type
    };
    if (id.isNotEmpty) {
      request['id'] = id;
    }
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/list',
        queryMap: request,
        complete: CommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取动态详情
  Future<CommunityModel?> getCommunityDynamicDetails({
    required int dynamicId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {'dynamicId': dynamicId},
        complete: CommunityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///点赞或者取消点赞
  likeOrCancelLike({required bool isLike, required int dynamicId}) async {
    try {
      await httpInstance.post(
        url: isLike ? 'community/dynamic/like' : 'community/dynamic/unLike',
        body: {'dynamicId': dynamicId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 评论点赞
  Future<bool?> dynamicCommentLike(int commentId) async {
    try {
      await httpInstance.post(url: 'community/dynamic/comment/saveLike', body: {
        'commentId': commentId,
      });
      return true;
    } catch (e) {
      return null;
    }
  }

  // 取消评论点赞
  Future<bool?> dynamicCommentUnLike(int commentId) async {
    try {
      await httpInstance.post(
        url: 'community/dynamic/comment/unLike',
        body: {'commentId': commentId},
      );
      return true;
    } catch (e) {
      return null;
    }
  }

  // toogle 点赞
  Future<bool?> toogleDynamicCommentLike(int commentId, {required bool? like}) {
    if (like == true) {
      return dynamicCommentUnLike(commentId);
    } else {
      return dynamicCommentLike(commentId);
    }
  }

  ///获取社区列表
  ///[type] 1-精选 2-最新 3-最热
  Future<List<CommunityModel>> getUserDynamicLists({
    required int userId,
    required int page,
    int pageSize = 20,
    int? dynamicType,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'userId': userId
    };
    if (dynamicType != null && dynamicType >= 0) {
      request['dynamicType'] = dynamicType;
    }
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/person/list',
        queryMap: request,
        complete: CommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取圈子列表
  Future<dynamic> getPublishTags() async {
    try {
      final response = await httpInstance.get(
        url: '/coterie/list',
        queryMap: {'isAll': true},
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///发布帖子
  Future<dynamic> publishRelease(Map<String, dynamic>? body) async {
    try {
      await httpInstance.post(
        url: '/community/dynamic/release',
        body: body,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<BloggerRecommendModel>?> getRecommendBloggerList() async {
    try {
      final resp = await httpInstance.get<BloggerRecommendModel>(
        url: 'blogger/recommend',
        complete: BloggerRecommendModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BloggerRecommendModel>?> getHotBloggerList() async {
    try {
      final resp = await httpInstance.get<BloggerRecommendModel>(
        url: 'blogger/hotBlogger',
        complete: BloggerRecommendModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getAttentionDynamicList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/attentionDynamicList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityPraise({
    required int dynamicId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = '';
      if (isLike == true) {
        apiUrl = "community/dynamic/unLike";
      } else {
        apiUrl = "community/dynamic/like";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityFavorite({
    required int dynamicId,
    required bool isFavorite,
  }) async {
    try {
      String apiUrl = '';
      if (isFavorite == true) {
        apiUrl = "community/dynamic/unFavorite";
      } else {
        apiUrl = "community/dynamic/favorite";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<CommunityModel>?> getDynamicAttentionList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/attentionDynamicList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<UserInfo?> getUserInfo({
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.post<UserInfo>(
        url: 'user/base/info',
        body: {"userId": userId},
        complete: UserInfo.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoLabelModel>?> getLabelList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoLabelModel>(
        url: 'video/tags/getTags',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoLabelModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getTopicList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'post': true,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> addVideo({
    required AddVideoModel bean,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "video/addVideo",
        body: bean.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> addVideoChoice({
    required ChoiceReleaseModel bean,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "video/choice/add",
        body: bean.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取合集卡列表
  Future<List<ChoiceCardModel>?> getChoiceCard() async {
    try {
      final resp = await httpInstance.get<ChoiceCardModel>(
        url: 'video/getChoiceCard',
        complete: ChoiceCardModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityReleaseProduct({
    required String classifyId,
    required String commodityDesc,
    required double price,
    required List<String> images,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "mall/commodity/release",
        body: {
          "classifyId": classifyId,
          "commodityDesc": commodityDesc,
          "price": price,
          "images": images,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<CommunityModel?> getDynamicInfo({
    required int dynamicId,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {
          'dynamicId': dynamicId,
        },
        complete: CommunityModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> buyCommunity({
    required int dynamicId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/pur",
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<UserInfo?> getContactInformation({
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.post<UserInfo>(
        url: 'user/view/contactInformation',
        body: {'userId': userId},
        complete: UserInfo.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<UserInfo?> reward({
    required int userId,
    required int gold,
  }) async {
    try {
      final resp = await httpInstance.post<UserInfo>(
        url: 'user/reward',
        body: {
          'userId': userId,
          'gold': gold,
        },
        complete: UserInfo.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getPersonDynamicList({
    required int userId,
    required int page,
    required int pageSize,
    int status = 2, //帖子状态(前端第一次默认传2已成功的)
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/person/list',
        queryMap: {
          'userId': userId,
          'page': page,
          'pageSize': pageSize,
          // 'status': status
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BloggerRecommendModel>?> getRewardList({
    required int dynamicId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BloggerRecommendModel>(
        url: 'user/rewardList',
        queryMap: {
          'dynamicId': dynamicId,
          'type': 1,
          'page': page,
          'pageSize': pageSize,
        },
        complete: BloggerRecommendModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<BetModel?> getBetInfo() async {
    try {
      final resp = await httpInstance.get<BetModel>(
        url: 'chess/bet/getOnBet',
        complete: BetModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<BetModel?> getBetDetail({
    required int betId,
  }) async {
    try {
      final resp = await httpInstance.get<BetModel>(
        url: 'chess/bet/getBetDetail',
        queryMap: {
          'betId': betId,
        },
        complete: BetModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<BetModel>?> getHistoryBet({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BetModel>(
        url: 'chess/bet/getHistoryBet',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: BetModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BetRecordModel>?> getBetByRecord({
    required int betId,
    required int videoId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BetRecordModel>(
        url: 'chess/bet/getVideoRecord',
        queryMap: {
          'betId': betId,
          'videoId': videoId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: BetRecordModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BetIncomeModel>?> getWinUserRecord({
    required int betId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BetIncomeModel>(
        url: 'chess/bet/getWinUserRecord',
        queryMap: {
          'betId': betId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: BetIncomeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommentDynamicModel>?> getBetComment({
    required int betId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'chess/bet/getCommentList',
        queryMap: {
          'betId': betId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommentDynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<BetStateModel?> getUserBetStat() async {
    try {
      final resp = await httpInstance.get<BetStateModel>(
        url: 'chess/bet/getUserBetStat',
        complete: BetStateModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  //商品详情
  Future<CommodityDetail?> getCommodityDetail({
    required int commodityId,
  }) async {
    try {
      final resp = await httpInstance.get<CommodityDetail>(
        url: 'mall/commodity/detail',
        queryMap: {
          'commodityId': commodityId,
        },
        complete: CommodityDetail.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<BetMineModel>?> getUserBetRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BetMineModel>(
        url: 'chess/bet/getUserBetRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: BetMineModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 购买商品
  Future<bool> commodityPur({
    int? commodityId,
    int? commodityNum,
    String? address,
    String? contact,
    String? receiver,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'mall/commodity/pur',
        body: {
          'commodityId': commodityId,
          'commodityNum': commodityNum,
          'address': address,
          'contact': contact,
          'receiver': receiver,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<List<SysSpecialCellModel>?> getSpecialAreas() async {
    try {
      final resp = await httpInstance.get<SysSpecialCellModel>(
        url: 'sys/getSpecialAreas',
        complete: SysSpecialCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<AnnouncementModel?> getAnnouncement() async {
    try {
      final resp = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann',
        complete: AnnouncementModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getHotTopic() async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'hot': true,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getTopic({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getPostTopic() async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoTagsModel>?> getVideoTags() async {
    try {
      final resp = await httpInstance.get<VideoTagsModel>(
        url: 'video/tags/list',
        queryMap: {
          'page': 1,
          'pageSize': 100,
        },
        complete: VideoTagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getDynamicList({
    required int loadType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'loadType': loadType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getTopicDynamicList({
    required String topicId,
    required int loadType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'topicId': topicId,
          'loadType': loadType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityAttention({
    required int toUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = 'bloggerAttention/attention/cancel';
      } else {
        apiUrl = 'bloggerAttention/attention';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'toUserId': toUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<CommentDynamicModel>?> getCommentList({
    required int dynamicId,
    required int parentId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'community/dynamic/commentList',
        queryMap: {
          'dynamicId': dynamicId,
          'parentId': parentId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommentDynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> favoritePicture({
    required int portrayPicId,
    required bool favorite,
  }) async {
    try {
      String apiUrl = 'portray/favoritePicture';
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'portrayPicId': portrayPicId,
          'favorite': favorite,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<ChitChatListModel>?> getChatRoomList({
    required int type,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ChitChatListModel>(
        url: 'chatRoom/list',
        queryMap: {
          'type': type,
          'page': page,
          'pageSize': pageSize,
        },
        complete: ChitChatListModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<CommunityTopicModel?> getTopicInfo({
    required String topicId,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/details',
        queryMap: {
          'topicId': topicId,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityRelease({
    required CommunityReleaseModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'community/dynamic/release',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communitySaveComment({
    required CommentSendModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> uploadVideo({
    required UploadVideoModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'video/addVideo',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
