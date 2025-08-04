import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/components/popup/dialog/video_downloaded_dialog.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/m3u8_download/m3u8_download_base_widget.dart';

import '../../../../assets/styles.dart';
import '../../../../components/easy_button.dart';
import '../../../../utils/color.dart';
import '../../../../utils/m3u8_download/m3u8_download_record.dart';
import '../../../../utils/m3u8_download/m3u8_downloader_manager.dart';

class ShortDownloadButton extends StatelessWidget {
  final M3u8DownloadRecord record;
  final int downloadNum;
  final VoidCallback? onTap;
  const ShortDownloadButton(this.record,
      {super.key, required this.downloadNum, this.onTap});

  Widget _buildBtn({
    required String text,
    required Color backgroudColor,
    required Color? textColor,
    VoidCallback? onTap,
  }) =>
      EasyButton(
        text,
        textStyle: TextStyle(color: textColor, fontSize: 13.w),
        backgroundColor: backgroudColor,
        height: 30.w,
        borderRadius: Styles.borderRadius.all(4.w),
        onTap: onTap,
      );

  void _registerDownload() async {
    if (downloadNum <= 0) {
      showAlertDialog(Get.context!,
          title: '温馨提示',
          message: '没有次数了,请前往充值VIP',
          onRightButton: () => Get.toVip());
      return;
    }
    final ok = await M3u8DownloadManager.register(record);
    onTap?.call();
    if (ok) {
      EasyToast.show('添加任务成功');
    } else {
      EasyToast.show('添加任务失败');
    }
  }

  @override
  Widget build(BuildContext context) => VideoDownloadBaseWidget(
        record.videoId,
        idleBuilder: (context) => _buildBtn(
          text: '下载',
          backgroudColor: COLOR.color_f50d4b,
          textColor: COLOR.white,
          onTap: _registerDownload,
        ),
        waitingBuilder: (context) => _buildBtn(
          text: '等待中',
          backgroudColor: COLOR.color_EEEEEE.withValues(alpha: .5),
          textColor: COLOR.color_666666,
          onTap: () {},
        ),
        downloadingBuilder: (context, event) => _buildBtn(
          text: event.progressPercentStr ?? '下载中',
          backgroudColor: COLOR.color_EEEEEE.withValues(alpha: .5),
          textColor: COLOR.color_666666,
          onTap: () {},
        ),
        successBuilder: (context) => _buildBtn(
          text: '下载完成',
          backgroudColor: COLOR.color_EEEEEE.withValues(alpha: .5),
          textColor: COLOR.color_666666,
          onTap: () {},
        ),
        errorBuilder: (context) => _buildBtn(
          text: '下载失败',
          backgroudColor: COLOR.color_EEEEEE.withValues(alpha: .5),
          textColor: COLOR.color_666666,
          onTap: () =>
              VideoDownloadedDialog(onConfirm: _registerDownload).show(),
        ),
      );
}
