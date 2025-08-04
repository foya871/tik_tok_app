import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_downloader_web/image_downloader_web.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:screenshot/screenshot.dart';

import '../../utils/logger.dart';
import '../easy_toast.dart';

class SaveScreen {
  static Future<bool> savePng(Uint8List capturedImage,
      {bool checkPermission = true}) async {
    final filename = 'screenshot_${DateTime.now().millisecondsSinceEpoch}.png';
    if (kIsWeb) {
      try {
        await WebImageDownloader.downloadImageFromUInt8List(
          uInt8List: capturedImage,
          name: filename,
        );
        return true;
      } catch (e) {
        logger.d('save web image error:$e');
        return false;
      }
    } else {
      try {
        if (checkPermission) {
          if (!await SaveScreen.permissionCheckAndRequestPhotos()) {
            return false;
          }
        }

        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/$filename');
        final buffer = file.openWrite();
        buffer.addStream(
            Stream.fromIterable([Uint8List.fromList(capturedImage)]));

        final result = await ImageGallerySaverPlus.saveFile(file.path);
        buffer.flush();
        await buffer.close();
        return result["isSuccess"] ?? false;
      } catch (e) {
        logger.d('save native image error:$e');
        return false;
      }
    }
  }

  static Future<bool> permissionCheckAndRequestPhotos() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    bool result;
    if (Platform.isAndroid) {
      final deviceInfo = await deviceInfoPlugin.androidInfo;
      final sdkInt = deviceInfo.version.sdkInt;
      result = await SaveScreen.permissionCheckAndRequest(
        sdkInt < 33 ? Permission.storage : Permission.photos,
      );
    } else if (Platform.isIOS) {
      result = await SaveScreen.permissionCheckAndRequest(Permission.photos);
    } else {
      assert(false, '不支持的操作系统');
      return false;
    }

    if (result) {
      return true;
    } else {
      EasyToast.show('如已授权请重新点击保存，否则请授权');
      return false;
    }
  }

  static Future<bool> permissionCheckAndRequest(Permission permission) async {
    if (!await permission.status.isGranted) {
      var status = await permission.request();
      if (status.isGranted) {
        return true;
      }

      // await Navigator.of(context).push(PageRouteBuilder(
      //     opaque: false,
      //     pageBuilder: ((context, animation, secondaryAnimation) {
      //       return PermissionRequestPage(permission, permissionTypeStr,
      //           isRequiredPermission: isRequiredPermission);
      //     })));
      return false;
    }
    return true;
  }

  static Future<void> onCaptureClick(
      BuildContext context, ScreenshotController screenshotController,
      {bool isBack = true}) async {
    if (kIsWeb) {
      // screenshotController
      //     .captureAsUiImage(delay: const Duration(milliseconds: 100))
      //     .then((capturedImage) async {
      //   final blob = html.Blob([capturedImage]);
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //   final anchor = html.AnchorElement()
      //     ..href = url
      //     ..download = 'photo.png';
      //   anchor.click();
      //   html.Url.revokeObjectUrl(url);
      // }).catchError((onError) {
      //   EasyToast.show('保存失败>>>${onError.toString()}');
      // });
      EasyToast.show('请自行用手机截屏保存分享哦～');
      return;
    }

    final permissionOk = await permissionCheckAndRequestPhotos();
    if (!permissionOk) return;
    try {
      final capturedImage = await screenshotController.capture(
          delay: const Duration(milliseconds: 50));
      if (capturedImage != null) {
        final ok = await SaveScreen.savePng(
          capturedImage,
          checkPermission: false,
        );
        if (ok) {
          EasyToast.show('保存成功');
        } else {
          EasyToast.show('保存失败');
        }
        if (isBack) {
          Get.back();
        }
      }
    } catch (e) {
      logger.d('save screen error:$e');
      EasyToast.show('保存失败');
    }
  }
}
