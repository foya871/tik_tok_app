/*
 * @Author: wangdazhuang
 * @Date: 2024-08-23 10:41:49
 * @LastEditTime: 2025-03-06 14:51:14
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/utils/ad_jump.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' as ddd;
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:install_plugin/install_plugin.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/storage_service.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/logger.dart';
import 'package:tik_tok_app/views/webview/webview_page.dart';
import 'package:universal_html/html.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../components/diolog/loading/loading_view.dart';
import '../components/easy_toast.dart';
import '../env/environment_service.dart';
import 'file_downloader.dart';

const urlPrefix = 'pdd://pdd/';

abstract class JumpProtocolEnum {
  //长视频 "pdd://pdd/video?videoId=123"
  static const video = 'video';

  //活动 "pdd://pdd/activity?url=https://www.baidu.com";
  static const activity = "activity";

  //会员  "pdd://pdd/rech";
  static const rech = 'rech';

  //钱包  "pdd://pdd/wall";
  static const wall = 'wall';

  //分享  "pdd://pdd/share";
  static const share = 'share';

  //加群  "pdd://pdd/group";
  static const group = 'group';

  //博主主页  "pdd://pdd/blogger?bloggerId=123";
  static const blogger = 'blogger';

  //游戏"pdd://pdd/game?gameId=123";
  static const game = 'game';

  //AI"pdd://pdd/ai";
  static const ai = 'ai';
}

//点击上报
void clickAdReport(params) async {
  httpInstance.post(url: 'sys/click/upload', body: params);
}

void jump2Ai() {
  ///跳转AI
  final storage = Get.find<StorageService>();
  final token = storage.token ?? '';
  final aiLink = storage.aiLink ?? '';
  if (aiLink.isEmpty) {
    showToast('ai链接非法!');
    return;
  }

  if (token.isEmpty) {
    showToast('token非法!');
    return;
  }

  ///https://aiall.sexbar.site
  final url = '$aiLink?token=$token&theme=dark&app=tiktok';
  _jumpInnnerWebView(jumUrl: url);
}

void _jumpInnnerWebView({required String jumUrl}) {
  ddd.Navigator.push(
    Get.context!,
    MaterialPageRoute(builder: (BuildContext context) {
      return AppWebViewPage(
        url: jumUrl,
      );
    }),
  );
}

// 跳转外部链接
void jumpExternalAddress(String url, params) async {
  if (params != null) {
    clickAdReport(params);
  }

  if (GetPlatform.isAndroid && url.contains(".apk")) {
    await _innerDownloadAndInstallApk(url);
    return;
  }

  Uri? path = Uri.tryParse(url);
  if (path == null) {
    logger.d('jumpExternalAddress bad url');
    return;
  }

  if (kIsWeb) {
    window.open(url, '_blank');
    return;
  }
  try {
    if (!await canLaunchUrl(path)) {
      logger.d('jumpExternalAddress can not launch url:$url');
      return;
    }

    if (!await launchUrl(path, mode: LaunchMode.externalApplication)) {
      logger.d('jumpExternalAddress launch fail url:$url');
    }
  } catch (e) {
    logger.d('jumpExternalAddress launch fail url:$url e:$e');
  }
}

//跳转内部
void jumpInternalAddress(String url) {
  if (SmartDialog.checkExist()) SmartDialog.dismiss();
  final adJumpAddress = url.substring(urlPrefix.length);
  if (adJumpAddress.startsWith(JumpProtocolEnum.video)) {
    final videoId = url.split('=')[1];
    //跳视频播放
    Get.toVideoPlayByVideoId(videoId: int.parse(videoId));
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.blogger)) {
    // final id = url.split('=')[1];
    //跳博主详情
    // Get.toBloggerDetail(userId: int.parse(id));
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.activity)) {
    //跳活动
    final storageService = Get.find<StorageService>();
    final token = storageService.token;
    final jumpurl = '${url.split('=')[1]}?token=$token';
    if (kIsWeb) {
      jumpExternalAddress(jumpurl, null);
      return;
    }
    ddd.Navigator.push(
      Get.context!,
      MaterialPageRoute(builder: (BuildContext context) {
        return AppWebViewPage(
          url: jumpurl,
        );
      }),
    );
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.rech)) {
    //跳会员
    Get.toVip(fromPosition: Jump2VipPageReportFromPositionTypeEnum.innerJump);

    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.wall)) {
    //跳钱包
    Get.toWallet(
        fromPosition: Jump2VipPageReportFromPositionTypeEnum.innerJump);
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.share)) {
    //跳分享
    Get.toShare();
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.group)) {
    //跳加群
    Get.toNamed(Routes.officialGroup);
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.ai)) {
    //跳AI
    jump2Ai();
    return;
  }
}

///在线客服
void kOnLineService({String onLineServiceUrl = ""}) {
  String url = onLineServiceUrl;
  if (url == "" || url.trim().isEmpty) {
    final us = Get.find<UserService>();
    if (us.url.isEmpty) {
      return;
    }
    url = (Environment.kbaseAPI + us.url).replaceFirst("api//", "");
  }
  launchUrlString(
    url,
    mode: LaunchMode.externalApplication,
    webViewConfiguration: const WebViewConfiguration(),
    browserConfiguration: const BrowserConfiguration(showTitle: true),
  );
}

void kAdjump(dynamic ad, adId, [type = 1]) {
  final params = {'adId': adId, 'type': type};
  if (ad == null) return;
  if (ad is String) {
    if (ad.startsWith(urlPrefix)) {
      //跳内部
      jumpInternalAddress(ad);
    } else {
      jumpExternalAddress(ad, params);
    }
  }
  if (ad is AdvertisementInfos && ad.adJump != null) {
    if (ad.adJump!.startsWith(urlPrefix)) {
      //跳内部
      jumpInternalAddress(ad.adJump!);
    } else {
      jumpExternalAddress(ad.adJump!, params);
    }
  }
}

void kAdInfoJump(AdvertisementInfos ad, [int type = 1]) =>
    kAdjump(ad, ad.adId, type);

_innerDownloadAndInstallApk(String url) async {
  ///apk内部直接下载安装
  var percentage = 0.0.obs;
  final res = await LoadingView.singleton.wrapWidget(
    context: Get.context!,
    background: Colors.black.withValues(alpha: 0.5),
    color: Colors.white,
    child: Obx(
      () => ddd.Text(
        '下载中:${percentage.value.toStringAsFixed(2)}%',
        style: const TextStyle(color: Colors.white),
      ),
    ),
    asyncFunction: () async {
      final res = await _androidInnerAppDownloadApk(url, (p) {
        percentage.value = p;
      });
      return res;
    },
  );
  if (res == FileDownloaderResult.fail) {
    EasyToast.show("下载失败，请重试!");
    return;
  }

  if (res == FileDownloaderResult.success) {
    final filePath = await filedownloader.fileSavePathForNative(url);
    final insRes = await InstallPlugin.install(filePath);
    EasyToast.show(insRes['isSuccess'] == true
        ? '安装成功'
        : '安装失败:${insRes['errorMessage'] ?? ''}');
    return;
  }
}

Future<FileDownloaderResult> _androidInnerAppDownloadApk(
    String apkURL, ValueCallback? percent) async {
  final res = await filedownloader.downloadMediaFile(apkURL,
      onProgress: (count, total) {
    final percentage = (count / total) * 100.0.toDouble();
    percent?.call(percentage);
  });
  return res;
}
