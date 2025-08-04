import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

const double _longCellCoverImageAspectRatio = 332 / 180;
const double _shortCellCoverImageAspectRatio = 107 / 142;

const Color _titleColor = Color(0xffffffff);

class GeneralVideoCell extends StatelessWidget {
  // const GeneralVideoCell(
  //     {super.key,
  //     required this.coverImageUrl,
  //     required this.title,
  //     required this.playTime,
  //     required this.watchNum,
  //     required this.videoType,
  //     required this.price,
  //     required this.videoId});
  final String coverImageUrl;
  final String title;
  final int playTime;
  final int watchNum;
  final int videoType;
  final num price;
  final int videoId;
  final VoidCallback? onTap;

  final double _cellCoverImageAspectRatio;

  /// 1-长视频 2-短视频
  final int _videoMark;

  const GeneralVideoCell.long({
    super.key,
    required this.coverImageUrl,
    required this.title,
    required this.playTime,
    required this.watchNum,
    required this.videoType,
    required this.price,
    required this.videoId,
  })  : _cellCoverImageAspectRatio = _longCellCoverImageAspectRatio,
        _videoMark = 1,
        onTap = null;

  const GeneralVideoCell.short({
    super.key,
    required this.coverImageUrl,
    required this.title,
    required this.playTime,
    required this.watchNum,
    required this.videoType,
    required this.price,
    required this.videoId,
    required this.onTap,
  })  : _cellCoverImageAspectRatio = _shortCellCoverImageAspectRatio,
        _videoMark = 2;

  Widget _buildTitle() {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13.sp,
        color: _titleColor,
        fontWeight: FontWeight.w400,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

//   videoMark	integer($int32)
// 视频标记：1-长视频 2-短视频

// videoType	integer($int32)
// 视频类型：0-普通视频 1-VIP视频 2-付费视频

  Widget _buildTopRight() {
    if (videoType == 0) {
      return Image.asset(
        AppImagePath.shi_pin_free_badge,
        width: double.infinity,
      );
    }
    if (videoType == 1) {
      return Image.asset(
        AppImagePath.shi_pin_vip_badge,
        width: double.infinity,
      );
    }

    if (videoType == 2) {
      return Stack(
        children: [
          Image.asset(
            AppImagePath.shi_pin_gold_badge,
            width: double.infinity,
          ),
          Positioned(
              top: 0,
              right: 0,
              left: 10.w,
              bottom: 0,
              child: Center(
                child: Text(
                  '${price.toInt()}',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: _titleColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ))
        ],
      );
    }

    return const SizedBox.expand();
  }

  Widget _buildCoverImage() {
    return AspectRatio(
      aspectRatio: _cellCoverImageAspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6.w),
        child: Stack(
          children: [
            ImageView(
              src: coverImageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.fill,
            ),
            Positioned(
                top: 5.w,
                right: 4.w,
                width: 34.w,
                height: 18.w,
                child: Center(child: _buildTopRight()))
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("coverImageUrl: $coverImageUrl");
    return GestureDetector(
      onTap: () {
        /// 跳转视频详情
        if (_videoMark == 1) {
          Get.toVideoPlayByVideoId(videoId: videoId);
        } else {
          onTap?.call();
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8.w,
        children: [
          _buildCoverImage(),
          _buildTitle(),
        ],
      ),
    );
  }
}
