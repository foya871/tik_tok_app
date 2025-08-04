import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../services/storage_service.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import 'comment/short_comment_input_dialog.dart';

// 弹幕 已开启 已关闭
class ShortVPBarrageStatusCell extends StatelessWidget {
  final int videoId;
  const ShortVPBarrageStatusCell(this.videoId, {super.key});

  StorageService get storageService => Get.find<StorageService>();

  Widget _buildStatusIcon(bool barrage) => Image.asset(
        barrage
            ? AppImagePath.short_living_comment_opened
            : AppImagePath.short_living_comment_closed,
        width: 24.w,
        height: 23.w,
      ).onTap(
        () => storageService.setShortSettings(barrage: !barrage),
      );

  Widget _buildStatusText(bool barrage) => Text(
        barrage ? '发弹幕' : '已关闭弹幕',
        style: TextStyle(
          color: COLOR.white.withValues(alpha: 0.8),
          fontSize: 13.w,
        ),
      );

  Widget _buildDivider() => Container(
        width: 1.w,
        height: 20.w,
        decoration: BoxDecoration(
          color: COLOR.white.withValues(alpha: 0.4),
          borderRadius: Styles.borderRadius.all(0.5.w),
        ),
      );

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable:
            storageService.listenable([StorageKey.shortSettingBarrage]),
        builder: (context, box, child) {
          final barrage = storageService.shortSettingBarrage;
          return Container(
            decoration: BoxDecoration(
              color: COLOR.white.withValues(alpha: 0.2),
              borderRadius: Styles.borderRadius.all(10.w),
            ),
            width: 211.w,
            padding:
                EdgeInsets.only(left: 10.w, right: 10.w, top: 7.w, bottom: 6.w),
            alignment: Alignment.center,
            child: Row(
              children: [
                _buildStatusIcon(barrage),
                9.horizontalSpace,
                _buildDivider(),
                10.horizontalSpace,
                _buildStatusText(barrage),
              ],
            ).onOpaqueTap(() async {
              if (!barrage) return;
              await ShortCommentInputDialog.replyVideo(videoId).show();
            }),
          );
        },
      );
}
