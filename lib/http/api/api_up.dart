/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-21 10:43:04
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-24 20:56:08
 * @FilePath: /tik_tok_app/lib/http/api/api_meet.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

part of 'api.dart';

extension ApiUp on _Api {
  Future<List<VideoBaseModel>?> fetchDailyFeaturedList(
      String dailyTime, int page,
      {int pageSize = 20}) async {
    try {
      final resp = await httpInstance.get(
          url: "video/getDailyFeatured",
          queryMap: {
            "dailyTime": dailyTime,
            "page": page,
            "pageSize": pageSize
          },
          complete: VideoBaseModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BloggerModel>?> fetchHotBlogger() async {
    try {
      final resp = await httpInstance.get(
          url: "blogger/hotBlogger", complete: BloggerModel.fromMap);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchHotVideo(int page,
      {int pageSize = 20}) async {
    try {
      final resp = await httpInstance.get(
          url: "video/getHotVideo",
          queryMap: {"page": page, "pageSize": pageSize},
          complete: VideoBaseModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> setUserAttention(int toUserId) async {
    try {
      final resp = await httpInstance
          .post(url: "user/attention", body: {"toUserId": toUserId});
      return resp != null;
    } catch (e) {
      return false;
    }
  }

  Future<List<BloggerModel>?> fetchRecommendBlogger() async {
    try {
      final resp = await httpInstance.get(
        url: "blogger/recommend",
        complete: BloggerModel.fromMap,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BloggerModel>?> fetchAttensionBlogger(int page,
      {int pageSize = 10}) async {
    try {
      final resp = await httpInstance.get(
          url: "user/attentionList",
          queryMap: {"page": page, "pageSize": pageSize},
          complete: BloggerModel.fromMap);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchAttentionUserVideos({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: "video/getAttentionUserVideos",
        queryMap: {"page": page, "pageSize": pageSize},
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchVideoLibrary(
    int page,
    int? sortType,
    String? tags,
    int? videoType, {
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: "video/videoLibrary",
          queryMap: {
            "page": page,
            "pageSize": pageSize,
            "sortType": sortType,
            "tags": tags,
            "videoType": videoType,
          },
          complete: VideoBaseModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoCollectionModel>?> fetchVideoCollection(
    int page,
    int? sortType, {
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: "video/choice/allList",
          queryMap: {
            "page": page,
            "pageSize": pageSize,
            "sortType": sortType,
          },
          complete: VideoCollectionModel.fromMap);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> setLikeVideo(int videoId) async {
    try {
      final resp = await httpInstance.post(
        url: "video/likeVideo",
        body: {"videoId": videoId},
      );
      return resp != null;
    } catch (e) {
      return false;
    }
  }

  Future<bool> setCancelLikeVideo(int videoId) async {
    try {
      final resp = await httpInstance.post(
        url: "video/cancelVideoLike",
        body: {"videoId": videoId},
      );
      return resp != null;
    } catch (e) {
      return false;
    }
  }

  Future<bool> setCancelFavoriteVideo(int videoId) async {
    try {
      final resp = await httpInstance.post(
        url: "video/cancelVideoFavorite",
        body: {"videoId": videoId},
      );
      return resp != null;
    } catch (e) {
      return false;
    }
  }

  Future<bool> setFavoriteVideo(int videoId) async {
    try {
      final resp = await httpInstance.post(
        url: "video/favorite",
        body: {"videoId": videoId},
      );
      return resp != null;
    } catch (e) {
      return false;
    }
  }
}
