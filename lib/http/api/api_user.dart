part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiUser on _Api {
  // 关注
  Future<bool> attentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: 'bloggerAttention/attention',
        body: {'toUserId': userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 取消关注
  Future<bool> cancelAttentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: 'bloggerAttention/attention/cancel',
        body: {'toUserId': userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // toogle关注
  Future<bool> toggleAttentionUser(int userId, {required bool? attention}) =>
      attention == true ? cancelAttentionUser(userId) : attentionUser(userId);

  ///在线/同城
  Future<List<BloggerBaseModel>?> getNearBy({
    required int page,
    required int pageSize,
    String? bodyShape,
    String? cityName,
    String? emotion,
    int? endAge,
    int? endHeight,
    int? endWeight,
    String? intention,
    required int loadType,
    String? prefer,
    int? startAge,
    int? startHeight,
    int? startWeight,
    String? searchWord,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'user/nearby/list',
        queryMap: {
          'bodyShape': bodyShape,
          'cityName': cityName,
          'emotion': emotion,
          'endAge': endAge,
          'endHeight': endHeight,
          'endWeight': endWeight,
          'intention': intention,
          'loadType': loadType,
          'page': page,
          'pageSize': pageSize,
          'prefer': prefer,
          'startAge': startAge,
          'startHeight': startHeight,
          'startWeight': startWeight,
          'searchWord': searchWord
        },
        complete: BloggerBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户发布的视频 用户视频列表
  Future<Map<String, dynamic>?> getUserVideosList({
    required int page,
    required int pageSize,
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryPersonVideoByType',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
        },
        complete: null,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  //用户喜欢的视频
  Future<Map<String, dynamic>?> getUserLikesVideoList({
    required int page,
    required int pageSize,
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/userLikes',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
        },
        complete: null,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取用户收藏的短视频
  Future<List<VideoBaseModel>> getUserShortFavorites({
    required int page,
    required int pageSize,
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取用户收藏的长视频
  Future<List<VideoBaseModel>> getUserLongFavorites({
    required int page,
    required int pageSize,
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'av/video/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取用户收藏的合集
  Future<List<CollectionCellModel>> getUserFavoriteVideoChoice({
    required int page,
    required int pageSize,
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getUserFavoriteVideoChoice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
        },
        complete: CollectionCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  // 收藏合集
  Future<bool> favoriteVideoChoice(int choiceId) async {
    try {
      await httpInstance.post(
        url: 'video/favoriteVideoChoice',
        body: {'choiceId': choiceId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///修改用户信息
  Future<bool> usermodifyInfo({
    String logo = '',
    String nickName = '',
    int? autoplayStatus,
    required int userId,
    String provinceCode = '',
    String provinceName = '',
    String cityCode = '',
    String cityName = '',
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        'userId': userId,
      };
      if (logo.isNotEmpty) {
        queryMap['logo'] = logo;
      }
      if (nickName.isNotEmpty) {
        queryMap['nickName'] = nickName;
      }
      if (autoplayStatus != null &&
          autoplayStatus >= 0 &&
          autoplayStatus <= 2) {
        queryMap['autoplayStatus'] = autoplayStatus;
      }
      if (provinceCode.isNotEmpty &&
          provinceName.isNotEmpty &&
          cityCode.isNotEmpty &&
          cityName.isNotEmpty) {
        queryMap['provinceCode'] = provinceCode;
        queryMap['provinceName'] = provinceName;
        queryMap['cityCode'] = cityCode;
        queryMap['cityName'] = cityName;
      }
      await httpInstance.post(
        url: 'user/modify/info',
        body: queryMap,
        complete: UserInfo.fromJson,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //用户打赏榜
  Future<List<BloggerRecommendModel>?> getUserRankList({
    required int page,
    required int pageSize,
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.get<BloggerRecommendModel>(
        url: 'user/rewardList',
        queryMap: {
          'userId': userId,
          'type': 2,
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

  ///更新博主广告位
  Future<Map<String, dynamic>?> changeBloggerAd({
    required String adImage,
    required String adJump,
  }) async {
    try {
      await httpInstance.post(
        url: 'bloggerAd/updateAd',
        body: {
          "adImage": adImage,
          "adJump": adJump,
        },
        complete: null,
      );
      return {'code': 'success'};
    } catch (e) {
      return null;
    }
  }

  ///举报用户
  Future<bool> reportUserAndVideo(
      {required int complainType,
      required int reportUserId,
      required String reason,
      String remark = '',
      List<String> imgs = const []}) async {
    try {
      await httpInstance.post(
        url: 'user/complaint',
        body: {
          'complainType': complainType,
          'reportUserId': reportUserId,
          'reason': reason,
          'remark': remark,
          'imgs': imgs,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 用户评分
  Future<bool> scoreUser(int userId, int workScore) async {
    try {
      await httpInstance.post(
        url: '/user/score',
        body: {'toUserId': userId, 'score': workScore},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //签到 获取奖励明细
  Future<List<DailyFitModel>?> getUserFitUserInfo() async {
    try {
      final resp = await httpInstance.get<DailyFitModel>(
        url: 'dailyFitUser/fitUserInfo',
        complete: DailyFitModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //签到 积分记录
  Future<List<PointsDetailModel>> getCheckinRewardInfo() async {
    try {
      final resp = await httpInstance.get<PointsDetailModel>(
        url: 'checkin/rewardInfo',
        complete: PointsDetailModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }
}
