part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 收藏、取消收藏视频
  Future<bool> toggleVideoFavorite(int videoId,
      {required bool favorite}) async {
    try {
      await httpInstance.post(
        url: favorite
            ? 'av/video/cancelVideoFavorites'
            : 'av/video/favoritesVideo',
        body: {'videoId': videoId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

// video/favoritesVideo
  // 点赞、取消点赞视频
  Future<bool> toggleVideoLike(int videoId, {required bool like}) async {
    try {
      await httpInstance.post(
        url: like ? 'video/cancelLike' : 'video/like',
        body: {'videoId': videoId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 获取标签
  Future<List<VideoBaseModel>?> fetchVideoListByTagTitle(
      {required String tagTitle,
      required int sortType,
      required int page,
      int? videoMark,
      int pageSize = 10}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryVideoByTag',
        queryMap: {
          'tagTitle': tagTitle,
          'sortType': sortType,
          'page': page,
          'pagesize': pageSize,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

// 获取视频标签
  Future<List<Map<String, dynamic>>?> fetchVideoTagsList(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tags/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: (json) => json,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 榜单视频
  Future<List<VideoBaseModel>?> fetchVideoRankByClassify({
    required int classifyId,
    required int page,
    required int pageSize,
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getRankVideos',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询网黄
  Future<PornographyListResp?> fetchPornography({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'content/getPornographyList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: PornographyListResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 短视频-关注
  Future<List<VideoBaseModel>?> fetchShortVideoFocusList({
    required int page,
    required int pageSize,
  }) =>
      _fetchShortVideo(
        page: page,
        pageSize: pageSize,
        recommend: false,
      );

  // 短视频
  Future<List<VideoBaseModel>?> _fetchShortVideo({
    required int page,
    required int pageSize,
    bool? recommend,
    bool? refresh,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryBrushVideos',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          //排序：1-关注 2-推荐
          'sortType': recommend == true ? 2 : 1,
          "refresh": refresh,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchVideoHouse({
    required int page,
    required int pageSize,
    int? sortMark,
    int? videoType,
    String? tagsTitle,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideoHouse',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortMark': sortMark,
          'videoType': videoType,
          'tagsTitle': tagsTitle,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///筛选条件查询视频
  Future<List<VideoBaseModel>?> fetchVideoByCondition({
    required int page,
    required int pageSize,
    required int classifyId,
    int? sortType,
    List<int>? tagsId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getByClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyId': classifyId,
          'sortType': sortType,
          'tagsId': tagsId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<AttentionUserVideosResp?> fetchAttentionUserVideo({
    required int page,
    required int pageSize,
    VideoSortType? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/attentionUserVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: AttentionUserVideosResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 标签列表
  Future<List<TagsModel>?> fetchTagsList({int? parentId}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tagsList',
        queryMap: {
          'parentId': parentId,
        },
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取视频列表
  Future<List<VideoBaseModel>?> fetchVideoList({
    required int page,
    required String classifyTitle,
    required int sortType,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideoByClassify',
        queryMap: {
          'page': page,
          'pageSize': 10,
          'classifyTitle': classifyTitle,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取标签列表
  Future<List<TagsModel>?> fetchTagsByClassify({
    required String classifyTitle,
  }) async {
    final resp = await httpInstance.get(
        url: 'video/getTagsByClassify',
        queryMap: {'classifyTitle': classifyTitle},
        complete: TagsModel.fromJson);
    return resp ?? [];
  }

  // 使用观影券
  Future<bool> buyVideoByCoupon(int videoId, {required bool isShort}) async {
    try {
      await httpInstance.post(
        url: 'video/useVideoCoupon',
        body: {'videoId': videoId, 'videoMark': isShort ? 2 : 1},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 提交帮助反馈
  Future<bool> commitFeedback(int videoId,
      {required String feedbackDesc, List<String>? images}) async {
    try {
      await httpInstance.post(
        url: 'video/feedback',
        body: {
          'videoId': videoId,
          'feedbackDesc': feedbackDesc,
          'images': images
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //获取评论
  Future<List<CommentModel>?> getVideoComment({
    required int videoId,
    int? parentId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: 'video/commentList',
          queryMap: {
            'parentId': parentId,
            'videoId': videoId,
            'page': page,
            'pageSize': pageSize,
          },
          complete: CommentModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 视频所有评论（弹幕用）
  Future<List<CommentModel>?> getVideoAllCommentList(int videoId) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/allCommentList',
        queryMap: {
          'videoId': videoId,
          'page': Consts.pageFirst,
          'pageSize': Consts.pageSizeMax,
        },
        complete: CommentModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 发布评论
  Future<bool> saveVideoComment({
    required int videoId,
    required String content,
    int? parentId,
    int? childId,
  }) async {
    try {
      await httpInstance.post(
        url: 'video/saveComment',
        body: {
          'videoId': videoId,
          'content': content,
          'topId': parentId, //
          'parentId': childId, // 这里服务器定义的parent有歧义，指的回复子评论
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
// video/getTagsByClassify
