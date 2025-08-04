/*
 * @Author: wangdazhuang
 * @Date: 2024-10-16 17:25:14
 * @LastEditTime: 2024-10-16 19:17:57
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/src/components/popup/dialog/video_in_waiting_dialog.dart
 */
import 'package:get/get.dart';
import 'package:tik_tok_app/components/popup/dialog/base_confirm_dialog.dart';

import '../../../routes/routes.dart';
import '../../utils/enum.dart';

class NotVipTipsDialog extends BaseConfirmDialog {
  NotVipTipsDialog(
      {String? title,
      String? desc,
      String? cancelText,
      String? confirmText,
      Jump2VipPageReportFromPositionType? from})
      : super(
          titleText: title ?? '下载失败',
          descText: desc ?? '您还不是会员，购买会员即可下载',
          cancelText: cancelText ?? '取消',
          confirmText: confirmText ?? '购买会员',
          autoBackOnCancel: true,
          autoBackOnConfirm: true,
          onConfirm: () => Get.toVip(
            fromPosition:
                from ?? Jump2VipPageReportFromPositionTypeEnum.selectedXiuZhen,
          ),
        );
}
