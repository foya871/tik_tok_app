import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../components/popup/dialog/base_confirm_dialog.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/enum.dart';

class ShortReasonTypeDialog<T> extends BaseConfirmDialog {
  static bool uniqueOpen = false;

  static String desc(VideoReasonTypeEnum reasonType) => switch (reasonType) {
        VideoReasonTypeValueEnum.NeedPay => '购买后可观看视频',
        _ => '升级后可观看视频'
      };

  static String btnText(VideoReasonTypeEnum reasonType) => switch (reasonType) {
        VideoReasonTypeValueEnum.NeedPay => '前往充值',
        _ => '开通会员'
      };

  static VoidCallback onTap(VideoReasonTypeEnum reasonType) =>
      switch (reasonType) {
        VideoReasonTypeValueEnum.NeedPay => Get.toWallet,
        _ => Get.toVip,
      };

  ShortReasonTypeDialog(VideoReasonTypeEnum reasonType)
      : super(
          titleText: '温馨提示',
          descText: desc(reasonType),
          cancelText: '取消',
          confirmText: btnText(reasonType),
          onConfirm: onTap(reasonType),
        );

  Future<T?> showUnique() async {
    if (uniqueOpen) return null;
    uniqueOpen = true;
    try {
      return await show();
    } finally {
      uniqueOpen = false;
    }
  }
}
