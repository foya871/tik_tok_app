/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-02-20 18:49:00
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/http/api/api_short_player.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiShortPlayer on _Api {
  Future<List<VideoBaseModel>> getVideoList({
    required int page,
    required int pageSize,
    required int loadType,
    String? cityName,
    QueryModel? queryModel,
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        'page': page,
        'pageSize': pageSize,
        'loadType': loadType,
        if (cityName != null) 'cityName': cityName,
        'createdType': queryModel?.createdType,
        'playTimeType': queryModel?.playTimeType,
      };

      if (queryModel?.tagTitles != null) {
        queryMap['tagTitles'] = queryModel?.tagTitles;
      }
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/list',
        queryMap: queryMap,
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  // 短视频-推荐
  Future<List<VideoBaseModel>?> fetchShortVideoRecommend({
    required int page,
    required int pageSize,
  }) =>
      fetchShortVideoList(page: page, pageSize: pageSize, sortType: 1);

  // 短视频列表
  Future<List<VideoBaseModel>?> fetchShortVideoList({
    required int page,
    required int pageSize,
    required int sortType,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryShortVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchRcommendVideoList() async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/recommendVideo',
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///购买视频
  Future<bool> buyVideoAction({required int videoId}) async {
    try {
      await httpInstance
          .post(url: 'tran/pur/video', body: {"videoId": videoId});
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 获取短视频详情
  Future<ShortVideoDetailModel?> fetchShortVideoDetail({
    required int videoId,
    CancelToken? token,
  }) async {
    try {
      final resp = await httpInstance.get<ShortVideoDetailModel>(
        // url: 'video/getShortVideoById',
        url: 'video/can/watch',
        queryMap: {"videoId": videoId},
        complete: ShortVideoDetailModel.fromJson,
        token: token,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  /// 关注或者取关某人
  Future<bool> focusAction(
      {required int userId, required bool attention}) async {
    try {
      await httpInstance.post(
        url: attention ? 'user/attention/cancel' : 'user/attention',
        body: {"toUserId": userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 获取猜你喜欢
  Future<List<VideoBaseModel>?> fetchGuessLikeVideoList({
    required int videoId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/guessLike',
        queryMap: {"videoId": videoId},
        complete: VideoBaseModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // /// 获取相关作品
  // Future<List<VideoBaseModel>?> fetchRelatedVideoListById({
  //   required int userId,
  // }) async {
  //   try {
  //     final resp = await httpInstance.get<VideoBaseModel>(
  //       url: 'video/queryPersonVideoByType',
  //       queryMap: {"userId": userId, "masterWork": true},
  //       complete: VideoBaseModel.fromJson,
  //     );
  //     return resp;
  //   } catch (e) {
  //     return null;
  //   }
  // }

  ///线路CDN列表
  Future<List<CdnRsp>?> fetchCdnLines({CancelToken? canelToken}) async {
    try {
      final resp = await httpInstance.get<CdnRsp>(
        url: 'video/cdn/cdnList',
        complete: CdnRsp.fromJson,
        token: canelToken,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///点赞视频评论
  Future<bool> likeVideoComment(
      {required bool toLike, required int commentId}) async {
    try {
      await httpInstance.post(
        url: toLike ? 'video/comment/saveLike' : 'video/comment/unLike',
        body: {"commentId": commentId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 获取收藏或者购买的视频
  Future<List<VideoBaseModel>?> fetchBuyedOrLikeShortVideoList(
      {required int page,
      required int pageSize,
      required int userId,
      required bool isBuy}) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: isBuy ? 'video/userPurVideo' : 'video/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
          "videoMark": 2
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///详情
  Future<VideoDetail?> fetchVideoDetailById({required int videoId}) async {
    try {
      final resp = await httpInstance.get<VideoDetail>(
          url: "video/getVideoById",
          complete: VideoDetail.fromJson,
          queryMap: {"videoId": videoId});
      return resp;
    } catch (_) {
      return null;
    }
  }

  ///收藏合集
  Future<bool> favoriteUserCollect(
      {required bool isCollect, required int collectionId}) async {
    try {
      await httpInstance.post(
        url: isCollect
            ? 'bloggerCollection/cancelFavorite'
            : 'bloggerCollection/favorite',
        body: {"collectionId": collectionId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///彩虹热点
  Future<List<VideoBaseModel>?> fetchRainBowhots() async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryHotVideos',
        queryMap: {"page": 1, "pageSize": 50},
        complete: VideoBaseModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///推荐博主列表
  Future<List<RecommendBloggerModel>?> getRecommendBloggerItems() async {
    try {
      final resp = await httpInstance.get<RecommendBloggerModel>(
        url: 'bloggerAttention/recommend',
        complete: RecommendBloggerModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  /// 获取关注列表
  Future<List<RecommendBloggerModel>?> getFocusBloggerItems() async {
    try {
      final resp = await httpInstance.get<RecommendBloggerModel>(
        url: 'bloggerAttention/attentionBloggers',
        complete: RecommendBloggerModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
