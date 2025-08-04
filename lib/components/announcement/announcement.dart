/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 15:41:18
 * @FilePath: /tik_tok_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:tik_tok_app/components/announcement/notice_box.dart';
import 'package:tik_tok_app/components/announcement/open_screen_ads.dart';
import 'package:tik_tok_app/components/announcement/version_update_box.dart';
import 'package:tik_tok_app/components/announcement/vertical_group_ads.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/activity/activity_model.dart';
import 'package:tik_tok_app/model/advertisements/app_update.dart';
import 'package:tik_tok_app/model/announcement/announcement.dart';
// import 'package:tik_tok_app/routes/routes.dart';

import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/color.dart';
// import 'package:tik_tok_app/utils/context_link.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';
import 'package:tik_tok_app/utils/logger.dart';
import '../../http/api/api.dart';
import '../../model/advertisements/ad_resp_model.dart';
import '../../model/advertisements/open_ads_model.dart';

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> toastList = [];

  void _nextOrDismiss() {
    if (acitveIdx.value == toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  ///活动弹窗广告 78个的那个
  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityAd(ActivityModel activity) {
    return Container(
      width: 280.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                        src: activity.coverPicture ?? '',
                        width: 280.w,
                        fit: BoxFit.fitWidth)
                    .onTap(() {
                  kAdjump(activity.actUrl, activity.actId, 2);
                  if (activity.actUrl!.contains('activity')) {
                    SmartDialog.dismiss();
                  }
                });
              }),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white)
              .onTap(_nextOrDismiss),
        ],
      ),
    );
  }

  AppUpdateModel? versionModel;
  //系统更新
  if (!kIsWeb && justBullet == false) {
    versionModel = await Api.checkVersion();
    // versionModel = AppUpdateModel.test();
    logger.d('update:${versionModel != null}');
    if (versionModel != null) {
      toastList.add(VersionUpdateBox(
        model: versionModel,
        dismiss: _nextOrDismiss,
      ));
    }
  }
  //公告
  if (justBullet == false) {
    final model = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    // final model = AnnouncementModel.test();
    if (model != null) {
      toastList.add(NoticeBox(
        model: model,
        dismiss: _nextOrDismiss,
      ));
    }
  }

  ///开屏广告
  if (justBullet == false) {
    OpenAdsModel? openAdModel = await httpInstance.get(
        url: "sys/partner/partnerAdList", complete: OpenAdsModel.fromJson);
    if (openAdModel != null) {
      final items = openAdModel.adList ?? [];
      if (items.isNotEmpty) {
        toastList.add(OpenScreenAds(
          models: items,
          dismiss: _nextOrDismiss,
        ));
      }
    }
  }

  //活动
  //活动 +弹窗广告
  final actList = initSequenceAdvertisementInfo(AdPlaceNameEnum.BULLET_WIDGET);
  if (actList.isNotEmpty) {
    final items = actList.slices(3);
    if (items.isNotEmpty) {
      for (List<AdvertisementInfos> arr in items) {
        toastList.add(VerticalGroupAds(
          models: arr,
          dismiss: _nextOrDismiss,
        ));
      }
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  void _maskTapAction() {
    final isAndroidForceUpdate = !kIsWeb &&
        versionModel != null &&
        versionModel.hasNewVersion == true &&
        versionModel.isForceUpdate == true;
    if (isAndroidForceUpdate) return;
    _nextOrDismiss();
  }

  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: COLOR.black.withValues(alpha: 0.8),
        builder: (_) {
          return BackdropFilter(
            filter: filter,
            child: ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, child) {
                return toastList[value];
              },
            ),
          );
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: _maskTapAction);
  }

  if (toastList.isEmpty) return;
  await showAllAds();
}
