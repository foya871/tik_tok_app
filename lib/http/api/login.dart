/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-23 14:22:34
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-03-10 17:05:26
 * @FilePath: /tik_tok_app/lib/http/api/login.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:async';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/model/user/user_info_model.dart';
import 'package:tik_tok_app/services/storage_service.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:tik_tok_app/utils/logger.dart';

final us = Get.find<UserService>();
final storageService = Get.find<StorageService>();

Future<bool> loginAPI(String deviceId) async {
  String? params;
  if (kIsWeb) {
    var ppp = Uri.base.queryParameters;
    params = jsonEncode(ppp).toString();
  } else {
    final text = await Clipboard.getData(Clipboard.kTextPlain);
    final content = text?.text;
    if (content != null && content.isNotEmpty) {
      logger.d('text from paste board >>> $content');
    }
    params = content;
  }
  final localStore = Get.find<StorageService>();
  const chanel = String.fromEnvironment('CHANNEL');
  try {
    UserInfo? resp = await httpInstance.post<UserInfo>(
        url: "user/traveler",
        body: {
          "deviceId": deviceId,
          'code': params,
          'chCode': chanel.isEmpty ? null : chanel,
          'ttb': 'tk',
        },
        complete: UserInfo.fromJson);
    if (resp == null || resp.token?.isEmpty == true) return false;
    localStore.saveUserInfo(resp);
    return true;
  } catch (_) {
    return false;
  }
}

//拉取广告
Future<bool> fecthAllAds() async {
  try {
    AdRspModel? ads = await httpInstance.get<AdRspModel>(
        url: 'sys/advertisement/list', complete: AdRspModel.fromJson);
    if (ads == null) return false;
    final t = DateTime.now().millisecondsSinceEpoch;
    final advertisementInfos = ads.advertisementInfos ?? [];
    // 过滤掉过期广告
    List<AdvertisementInfos> unOverdueAds = advertisementInfos
        .where((v) => DateTime.parse(v.adStopTime!).millisecondsSinceEpoch > t)
        .toList();
    ads.advertisementInfos = unOverdueAds;
    final localStore = Get.find<StorageService>();
    localStore.setAdvertisement(ads);
    return true;
  } catch (e) {
    return false;
  }
}
