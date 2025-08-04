import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/model/video_comment_cell_model/video_comment_cell_model.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class CommentCellFooter extends StatefulWidget {
  const CommentCellFooter(
      {super.key,
      required this.commentId,
      required this.videoId,
      required this.replyNum});

  final int commentId;
  final int videoId;
  final int replyNum;

  @override
  State<CommentCellFooter> createState() => _CommentCellFooterState();
}

class _CommentCellFooterState extends State<CommentCellFooter> {
  List<VideoCommentCellModel> replyItems = [];
  int _page = 1;
  final _pageSize = 10;

  int get remainingReplyNum => widget.replyNum - replyItems.length;

  void updatePage() {
    _page += 1;
  }

  Future<void> getReplyList() async {
    try {
      final result = await Get.find<VideoCommentController>(
              tag: Utils.generateVideoCommentControllerTag(widget.videoId))
          .getReplyList(
              page: _page, pageSize: _pageSize, commentId: widget.commentId);
      replyItems.addAll(result);
      updatePage();
      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Widget _wrap(Widget child) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
      decoration: BoxDecoration(
        color: const Color(0xff212326),
        borderRadius: BorderRadius.circular(5.w),
      ),
      child: child,
    );
  }

  Widget _buildReplyItem(VideoCommentCellModel item) {
    return SizedBox(
      width: double.infinity,
      child: RichText(
        textAlign: TextAlign.left,
        text: TextSpan(
          children: [
            TextSpan(
                text: '${item.creator?.nickName ?? ''}:',
                style: TextStyle(
                  color: const Color(0xffa6323d),
                  fontSize: 12.sp,
                )),
            WidgetSpan(child: SizedBox(width: 5.w)),
            if (item.beUser != null)
              TextSpan(
                text: ' 回复 ',
                style: TextStyle(
                  color: const Color(0xff8e8e93),
                  fontSize: 12.sp,
                ),
              ),
            if (item.beUser != null)
              TextSpan(
                text: '${item.beUser?.nickName ?? ''}:',
                style: TextStyle(
                  color: const Color(0xffa6323d),
                  fontSize: 12.sp,
                ),
              ),
            // WidgetSpan(child: SizedBox(width: 5.w)),
            TextSpan(
              text: item.content ?? '',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ).onTap(() {
        Get.find<VideoCommentController>(
                tag: Utils.generateVideoCommentControllerTag(widget.videoId))
            .setReplyCommentModel(item);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.replyNum == 0) {
      return const SizedBox.shrink();
    }

    if (replyItems.isEmpty) {
      return _wrap(Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "查看 $remainingReplyNum 条回复",
            style: TextStyle(
              color: const Color(0xff8e8e93),
              fontSize: 11.sp,
            ),
          ).onTap(() {
            getReplyList();
          }),
          Icon(
            Icons.arrow_forward_ios,
            color: const Color(0xff8e8e93),
            size: 11.sp,
          ),
        ],
      ));
    }

    return _wrap(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5.w,
        children: [
          ...replyItems.map((e) => _buildReplyItem(e)),
          if (remainingReplyNum > 0)
            Text(
              "查看 $remainingReplyNum 条回复",
              style: TextStyle(
                color: const Color(0xff8e8e93),
                fontSize: 11.sp,
              ),
            ).onTap(() {
              getReplyList();
            }),
        ],
      ),
    );
  }
}
