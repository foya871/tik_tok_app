import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_utils/src/platform/platform.dart';

import '../../../components/easy_toast.dart';
import '../../../components/popup/dialog/video_downloaded_dialog.dart';
import '../../../components/popup/dialog/video_in_waiting_dialog.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/play/video_detail_model.dart';
import '../../../utils/extension.dart';
import '../../../utils/m3u8_download/m3u8_download_base_widget.dart';
import '../../../utils/m3u8_download/m3u8_downloader_manager.dart';

class VideoProgressDownloadButton extends StatefulWidget {
  final VideoDetail detail;
  final bool canWatch;
  const VideoProgressDownloadButton(
      {super.key, required this.detail, required this.canWatch});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<VideoProgressDownloadButton> {
  void _onTap() {
    if (widget.canWatch == false) {
      return;
    }
    if (GetPlatform.isWeb) {
      SmartDialog.showToast("仅安卓版本支持,请下载安卓客户端!", alignment: Alignment.center);
      return;
    }
    //原生下载
    if (widget.detail.videoUrl.isEmpty) return;
    final videoId = widget.detail.videoId;
    final record = M3u8DownloadManager.getRecord(videoId);
    if (record != null) {
      if (record.isSuccess) {
        VideoDownloadedDialog(onConfirm: () => _registerDownload()).show();
        return;
      } else if (record.isWaiting) {
        VideoInWaitingDialog().show();
        return;
      } else {
        // 之前失败直接下载
      }
    }
    _registerDownload();
  }

  void _registerDownload() async {
    final ok = await M3u8DownloadManager.registerByDetail(widget.detail);
    if (ok) {
      EasyToast.show('添加任务成功');
    } else {
      EasyToast.show('添加任务失败');
    }
  }

  Widget _buildDownloadStatus(String text) =>
      Text(text, style: TextStyle(fontSize: 12.sp));

  Widget _buildDownload() {
    return VideoDownloadBaseWidget(
      widget.detail.videoId,
      idleBuilder: (_) => _buildDownloadStatus('下载'),
      waitingBuilder: (_) => _buildDownloadStatus('等待中'),
      downloadingBuilder: (_, event) =>
          _buildDownloadStatus(event.progressPercentStr ?? '下载中'),
      successBuilder: (_) => _buildDownloadStatus('已下载'),
      errorBuilder: (_) => _buildDownloadStatus('下载失败'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppImagePath.player_ic_download,
          height: 16.w,
        ),
        SizedBox(width: 2.w),
        _buildDownload(),
      ],
    ).onTap(_onTap);
  }
}
