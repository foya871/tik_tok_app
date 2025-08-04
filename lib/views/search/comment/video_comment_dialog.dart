import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:tik_tok_app/modules/video_comment_module/controller.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/views/search/comment/video_comment_page.dart';

import '../../../modules/video_comment_module/video_comment_module.dart';
import '../../../utils/utils.dart';

class VideoCommentDialog extends AbstractBottomSheet {
  VideoCommentDialog(this.videoId) : super(isScrolledControlled: true) {
    Get.put(VideoCommentController(videoId: videoId),
        tag: Utils.generateVideoCommentControllerTag(videoId));
  }
  final int videoId;

  @override
  Widget build() {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: Styles.borderRadius.top(12.w),
      ),
      constraints: BoxConstraints(maxHeight: 0.6.sh),
      child: VideoCommentPage(
        videoId: videoId,
      ),
    );
  }
}
