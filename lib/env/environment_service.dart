/*
 * @Author: wangdazhuang
 * @Date: 2024-08-01 17:22:04
 * @LastEditTime: 2025-06-20 16:36:15
 * @LastEditors: wdz
 * @FilePath: /tik_tok_app/lib/env/environment_service.dart
 */

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

abstract class Environment {
  static const Duration canWatchIsFalseDuration = Duration(seconds: 20);

  static get enableM3u8DownloadLog => false;

  static get enableAPiLog => true;

  ///是否是debug模式 true debu模式 false release模式
  static get _useDevApi => kDebugMode;

  ///选线成功 web平台默认true
  static bool get apiLinesOk => GetPlatform.isWeb || androidiOSAPI.isNotEmpty;

  ///线上正式环境域名
  static List<String> get _releaseLines => [
        getRandomFanDomain('*.js5yhaqbh.xyz'),
        getRandomFanDomain('*.kagj70wzx.xyz'),
        getRandomFanDomain('*.kkif4p0h4.xyz'),
        getRandomFanDomain('*.l4n1p22ni.xyz'),
      ];

  ///测试环境api域名
  static List<String> get _testLines => ['http://118.107.45.22:19911'];

  static List<String> get apiList {
    if (_useDevApi) {
      return [
        ///debug测试
        // ..._testLines,

        ///debu正式
        ..._releaseLines,
      ];
    } else {
      ///release模式(正式)
      return _releaseLines;
      // return _testLines;
    }
  }

  static List<String> get backupApisJsonURL {
    if (_useDevApi) {
      return [];
    } else {
      return [
        "https://d2pugxkmpwkrrb.cloudfront.net/tk.json",
        "https://d1t0927j1z5rr1.cloudfront.net/tk.json",
      ];
    }
  }

  static String getRandomFanDomain(String fanDomain) {
    String domain = fanDomain;
    // 随机生成 3 到 5 位的小写字母
    final Random random = Random();
    final int length = random.nextInt(3) + 3;
    const String chars = 'abcdefghijklmnopqrstuvwxyz';
    // 生成随机小写字母字符串
    String randomString = List.generate(length, (index) {
      return chars[random.nextInt(chars.length)];
    }).join();

    // 将随机生成的字母字符串拼接到域名后
    String newDomain = "https://$randomString.${domain.substring(2)}";

    return newDomain;
  }

  static String androidiOSAPI = '';

  static bool get isChooseSuccess =>
      GetPlatform.isWeb || androidiOSAPI.isNotEmpty;

  static String get kbaseAPI {
    String address = '';
    if (kIsWeb) {
      if (kDebugMode) {
        /// 这里需要改为自己本机的局域网 IP
        address = 'http://localhost:5271';
        const addressEnv = String.fromEnvironment('__WEB_PROXY_ADDRESS__');
        if (addressEnv.isNotEmpty && addressEnv.startsWith('http://192.')) {
          address = addressEnv;
        }
      }
    }
    return kIsWeb ? '$address/api/' : androidiOSAPI;
  }

  static String buildAuthPlayUrlString(
          {String? videoUrl, String? authKey, String? id}) =>
      '${kbaseAPI}m3u8/decode/authPath?path=${videoUrl ?? ''}${authKey == null || authKey.isEmpty == true ? '' : '&auth_key='}${authKey ?? ''}${id == null ? '' : '&id='}${id ?? ''}';

  static Uri? tryBuildAuthPlayUrl(
          {String? videoUrl, String? authKey, String? id}) =>
      Uri.tryParse(
          buildAuthPlayUrlString(videoUrl: videoUrl, authKey: authKey, id: id));

  static Uri buildAuthPlayUrl(
          {String? videoUrl, String? authKey, String? id}) =>
      Uri.parse(
          buildAuthPlayUrlString(videoUrl: videoUrl, authKey: authKey, id: id));
}
