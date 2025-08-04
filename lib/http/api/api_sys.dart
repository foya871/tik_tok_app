/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-06-19 15:42:37
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /tik_tok_app/lib/http/api/api_sys.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  ///应用推荐和系统消息
  ///type 1:应用推荐 2:系统消息
  fetchAnnouncement(
      {required int type, int page = 1, int pageSize = 20}) async {
    try {
      final queryMap = {
        'type': type,
      };
      if (type == 2) {
        queryMap['page'] = page;
        queryMap['pageSize'] = pageSize;
      }

      final resp = await httpInstance.get(
        url: 'sys/ann',
        queryMap: queryMap,
        complete: AnnouncementModel.fromJson,
      );
      if (type == 1) {
        return resp;
      } else {
        return resp ?? [];
      }
    } catch (e) {
      if (type == 1) {
        return null;
      } else {
        return [];
      }
    }
  }

  /// 系统消息
  Future<List<SystemNoticeModel>?> fetchSystemNotice(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<String> getNewCustomerService(String domain, String deviceId) async {
    try {
      final response = await httpInstance.get(
        url: '${domain}news/customer/sign/tourists',
        queryMap: {
          'deviceId': deviceId,
        },
        complete: ServiceModel.fromJson,
      );
      if (response != null) {
        ServiceModel serviceModel = response;
        return serviceModel.signUrl ?? "";
      }
      return "";
    } catch (e) {
      return "";
    }
  }

  Future<void> reportJump2VipPage(

      /// 跳转源
      {required Jump2VipPageReportFromPositionType distinguishType,

      /// 充值类型：1-VIP 2-金币
      int? type = 1}) async {
    httpInstance.post(url: "sys/jump/recharge/report", body: {
      'distinguishType': distinguishType,
      'type': type,
    });
  }

  ///检查更新
  Future<AppUpdateModel?> checkVersion() async {
    try {
      final versionModel = await httpInstance.get<AppUpdateModel>(
          url: 'sys/version/update', complete: AppUpdateModel.fromJson);
      if (versionModel is AppUpdateModel &&
          versionModel.hasNewVersion == true) {
        return versionModel;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  ///获取AI链接
  Future<String?> fetchAILink({CancelToken? cancelToken}) async {
    try {
      final resp = await httpInstance.get(
        url: "aiboxNew/getJumpLink",
        token: cancelToken,
      );
      if (resp case {'data': String url}) {
        await Get.find<StorageService>().updateAiLink(url);
        return url;
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
