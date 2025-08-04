import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/video_comment_cell_model/video_comment_cell_model.dart';
import 'package:tik_tok_app/modules/video_comment_module/controller.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'comment_cell_content.dart';
import 'comment_cell_footer.dart';
import 'comment_cell_header.dart';

class CommentCell extends StatefulWidget {
  const CommentCell({super.key, required this.model, required this.videoId});

  final VideoCommentCellModel model;
  final int videoId;

  @override
  State<CommentCell> createState() => _CommentCellState();
}

class _CommentCellState extends State<CommentCell> {
  int page = 1;
  int pageSize = 30;

  /// 是否展开
  bool isExpand = false;

  /// 二级回复
  List<VideoCommentCellModel> replyItems = [];

  late VideoCommentController _videoCommentController;

  @override
  void initState() {
    _videoCommentController = Get.find<VideoCommentController>(
        tag: Utils.generateVideoCommentControllerTag(widget.videoId));
    super.initState();
  }

  void updatePage() {
    page++;
    getSecondCommentList();
    if (mounted) {
      setState(() {});
    }
  }

  /// 获取二级回复
  Future getSecondCommentList() async {
    try {
      final result = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          "videoId": widget.videoId,
          "page": page,
          "pageSize": pageSize,
          "parentId": widget.model.commentId,
        },
        complete: VideoCommentCellModel.fromJson,
      );
      if (result is List<VideoCommentCellModel> == false) {
        return;
      }
      replyItems.addAll(result);
      if (mounted) {
        setState(() {});
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      // spacing: 15.w,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CommentCellHeader(
          logo: widget.model.creator?.logo ?? '',
          nickName: widget.model.creator?.nickName ?? '',
          time: widget.model.createdAt ?? '',
          officialComment: widget.model.officialComment ?? false,
          createdAt: widget.model.createdAt ?? '',
        ),
        SizedBox(height: 7.w),
        Padding(
          padding: EdgeInsets.only(left: 40.w),
          child: CommentCellContent(
            content: widget.model.content ?? '',
          ).onTap(() {
            _videoCommentController.setReplyCommentModel(widget.model);
          }),
        ),
        if (widget.model.replyNum != null && widget.model.replyNum! > 0)
          Padding(
            padding: EdgeInsets.only(left: 40.w, top: 5.w),
            child: CommentCellFooter(
              commentId: widget.model.commentId ?? 0,
              videoId: widget.videoId,
              replyNum: widget.model.replyNum ?? 0,
            ),
          ),
      ],
    );
  }
}
