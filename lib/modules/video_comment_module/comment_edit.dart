import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/video_comment_cell_model/video_comment_cell_model.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class CommentEdit extends StatefulWidget {
  const CommentEdit({super.key, required this.videoId});

  final int videoId;

  @override
  State<CommentEdit> createState() => _CommentEditState();
}

class _CommentEditState extends State<CommentEdit> {
  VideoCommentCellModel? selectedItem;
  late VideoCommentController _videoCommentController;

  @override
  void initState() {
    _videoCommentController = Get.find<VideoCommentController>(
        tag: Utils.generateVideoCommentControllerTag(widget.videoId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          top: 14.w, bottom: kIsWeb ? 37.w : 14.w, left: 0.w, right: 0.w),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(right: 6.w),
        decoration: BoxDecoration(
            color: const Color(0xff222222),
            borderRadius: BorderRadius.circular(10.w)),
        child: Row(
          children: [
            Expanded(
              child: Container(
                  height: 40.w,
                  width: 372.w,
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: SizedBox(
                    height: 44.w,
                    width: double.infinity,
                    child: GetBuilder<VideoCommentController>(
                      init: _videoCommentController,
                      builder: (_) {
                        return TextField(
                          cursorHeight: 20.w,
                          focusNode: _.focusNode,
                          controller: _.textEditingController,
                          textAlignVertical: TextAlignVertical.center,
                          textInputAction: TextInputAction.done,
                          onEditingComplete: () {
                            _.replyComment();
                          },
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                          cursorColor: const Color(0xff999999),
                          decoration: InputDecoration(
                            hintText: _.replyNickName.isEmpty
                                ? "请输入..."
                                : '回复@${_.replyNickName}',
                            hintStyle: TextStyle(
                                color: const Color(0xff999999),
                                fontSize: 14.sp),
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.only(bottom: 10.w),
                            border: InputBorder.none,
                            labelStyle:
                                TextStyle(color: Colors.black, fontSize: 15.sp),
                          ),
                        );
                      },
                    ),
                  ).marginHorizontal(4.w)),
            ),
            AppBgView(
              width: 40.w,
              height: 38.w,
              radius: 19.w,
              child: Image.asset(
                AppImagePath.community_comment_send,
                width: 20.w,
              ),
              onTap: () {
                _videoCommentController.replyComment();
              },
            )
          ],
        ),
      ),
    );
  }
}
