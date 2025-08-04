part of 'api.dart';

extension ApiMeet on _Api {
  Future<List<MeetUserListModel>?> fetchMeetUserListByCityName(
      String cityName, int meetType, int page, int pageSize) async {
    try {
      final resp = await httpInstance.get(
          url: "meet/user/list",
          queryMap: {
            "cityName": cityName,
            "meetType": meetType,
            "page": page,
            "pageSize": pageSize
          },
          complete: MeetUserListModel.fromMap);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<MeetUserDetailModel?> fetchMeetUserDetailById(int id) async {
    try {
      final resp = await httpInstance.get(
          url: "meet/user/dtl",
          queryMap: {"meetUserId": id},
          complete: MeetUserDetailModel.fromMap);
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> setMeetUserUnlikeId(String id) async {
    try {
      await httpInstance.post(
        url: "meet/user/unlike",
        body: {"meetUserId": id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<UnlockRecordModel>?> fetchUnlockRecords(int page,
      {int pageSize = 20}) async {
    try {
      final resp = await httpInstance.get(
          url: "meet/user/myUnlockList",
          queryMap: {"page": "$page", "pageSize": "$pageSize"},
          complete: UnlockRecordModel.fromMap);
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<UnlockRecordModel>?> fetchCityList(int page,
      {int pageSize = 20}) async {
    try {
      final resp = await httpInstance.get(
          url: "meet/user/myUnlockList",
          queryMap: {"page": "$page", "pageSize": "$pageSize"},
          complete: UnlockRecordModel.fromMap);

      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<RegionListModel?> fetchRegionList() async {
    try {
      final resp = await httpInstance.get(
          url: "region/regionList", complete: RegionListModel.fromMap);
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<String?> setMeetUserUnlock(int id) async {
    try {
      final resp = await httpInstance.post(
          url: "meet/user/unlock",
          body: {"meetUserId": id},
          complete: (map) {
            return "${map["contactDtl"]}";
          });
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> setMeetUserReservation(int id, String contactDetails) async {
    try {
      await httpInstance.post(
        url: "meet/user/reservation",
        body: {
          "meetUserId": id,
          "contactDetails": contactDetails,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> meetReportSubmit(
      {required int meetUserId,
      required int reasonType,
      String? otherReason,
      List<String>? images}) async {
    final params = {
      'meetUserId': meetUserId,
      'reasonType': reasonType,
      'otherReason': otherReason,
      'images': images,
    };

    if (images == null || images.isEmpty) {
      params.remove('images');
    }

    if (otherReason == null || otherReason.isEmpty) {
      params.remove('otherReason');
    }

    try {
      await httpInstance.post(url: "meet/user/custom/complaint", body: params);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<MeetCommentListModel>> fetchCommentList(
      int meetUserId, int parentId, int page,
      {int pageSize = 20}) async {
    try {
      final resp = await httpInstance.get(
          url: "meet/user/custom/commentList",
          queryMap: {
            "meetUserId": meetUserId,
            "parentId": parentId,
            "page": page,
            "pageSize": pageSize
          },
          complete: MeetCommentListModel.fromMap);
      return resp;
    } catch (e) {
      return [];
    }
  }

  Future<bool> saveComment(
    String content,
    int meetUserId,
    int parentId,
    int topId,
    String img,
  ) async {
    try {
      final result = await httpInstance.post(
        url: "meet/user/custom/saveComment",
        body: {
          "content": content,
          "img": img,
          "meetUserId": meetUserId,
          "parentId": parentId,
          "topId": topId
        },
      );
      logger.i(result);
      return true;
    } catch (e) {
      return false;
    }
  }
}
