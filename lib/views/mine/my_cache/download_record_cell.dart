import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../model/axis_cover.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../../../utils/localserver/local_static_server.dart';
import '../../../utils/m3u8_download/m3u8_download_base_widget.dart';
import '../../../utils/m3u8_download/m3u8_download_record.dart';

class DownloadRecordCell extends StatelessWidget {
  final M3u8DownloadRecord record;

  const DownloadRecordCell({super.key, required this.record});

  _buildDownloadStatus() {
    if (record.isError) {
      return '下载失败';
    }
    if (record.isSuccess) {
      return '下载成功';
    }
    if (record.isCancel) {
      return '已取消';
    }
    return '下载中';
  }

  VideoBaseModel get video => VideoBaseModel.fromJson(
        {
          "videoId": record.videoId,
          'coverImg': [record.cover],
          'title': record.title,
          'width': record.width,
          'height': record.height
        },
      );

  Widget _buildCover() => ImageView(
        src: video.coverByAxis(CoverImgAxis.verticalFirst),
        width: double.infinity,
        height: video.width == 0 || video.height == 0
            ? 229.w
            : 182.w * (video.height / video.width) >= 258.w
                ? 258.w
                : 182.w * (video.height / video.width),
        fit: BoxFit.cover,
        borderRadius: BorderRadius.circular(5.w),
        axis: CoverImgAxis.verticalFirst,
      );

  Widget _buildProgressIndicator(double? value, {String? tips}) {
    String progress = '';
    if (value != null) {
      progress = '${(value * 100).toStringAsFixed(2)}%';
    }
    return SizedBox(
      width: 120.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6.w),
        child: Stack(
          children: [
            LinearProgressIndicator(
              backgroundColor: Colors.white.withValues(alpha: 0.5),
              color: COLOR.hexColor("#f75159"),
              minHeight: 12.w,
              value: value,
            ),
            Positioned.fill(
                child: Center(
              child: Text(
                tips ?? progress,
                style: TextStyle(
                  color: Styles.color.whiteText,
                  fontSize: Styles.fontSize.xxs,
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget _buildProgressSuccess() => _buildProgressIndicator(1.0);
  Widget _buildProgressWaiting() => _buildProgressIndicator(0.0, tips: '等待中');
  Widget _buildProgressFail() => _buildProgressIndicator(0.0, tips: '下载失败');

  Widget _buildProgress() {
    if (record.isError) {
      return _buildProgressFail();
    } else if (record.isSuccess) {
      return _buildProgressSuccess();
    }
    return VideoDownloadBaseWidget(
      record.videoId,
      idleBuilder: (_) => Container(),
      waitingBuilder: (_) => _buildProgressWaiting(),
      downloadingBuilder: (_, event) =>
          _buildProgressIndicator(event.progress, tips: '下载中'),
      successBuilder: (_) => _buildProgressSuccess(),
      errorBuilder: (_) => _buildProgressFail(),
    );
  }

  void _tap() {
    if (record.isSuccess) {
      final url = LocalStaticServer.remoteM3u82Local(videoId: record.videoId);
      Get.toComonVideoPlay(
        url: url,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    stack.add(Positioned(
        left: 5.w,
        right: 5.w,
        bottom: 5.w,
        child: Row(
          children: [
            TextView(
                text: _buildDownloadStatus(),
                color: Colors.white,
                fontSize: 12.w),
            5.horizontalSpace,
            Expanded(child: _buildProgress())
          ],
        )));
    return SizedBox(
      width: 162.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(children: stack).onTap(_tap),
          5.verticalSpace,
          TextView(
            text: record.title,
            color: Colors.white,
            fontSize: 14.w,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }
}
