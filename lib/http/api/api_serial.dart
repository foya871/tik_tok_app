part of 'api.dart';

extension ApiSerial on _Api {
  ///创建剧集
  Future<bool> addVideoSerial({
    required String name,
    required String coverImg,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "videoSerial/addSerial",
        body: {
          "name": name,
          "coverImg": coverImg,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 获取剧集列表
  Future<List<CommunitySerialModel>> getVideoSerialList({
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
        url: 'videoSerial/getVideoSerialList',
        queryMap: request,
        complete: CommunitySerialModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  //  剧集视频列表
  Future<List<VideoBaseModel>?> getVideoSerialVideos(
      {required int serialId, required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
          url: 'videoSerial/getSerialVideo',
          queryMap: {
            'serialId': serialId,
            'page': page,
            'pageSize': pageSize,
          },
          complete: VideoBaseModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
