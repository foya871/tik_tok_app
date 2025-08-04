import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/video_comment_cell_model/video_comment_cell_model.dart';

class VideoCommentController extends GetxController {
  final focusNode = FocusNode();
  final textEditingController = TextEditingController();
  final int videoId;
  int parentId = 0;
  int topId = 0;

  bool isReplying = false;
  String replyNickName = "";

  // VideoCommentCellModel? replyCommentModel;

  VideoCommentController({required this.videoId});

  void setReplyCommentModel(VideoCommentCellModel? model) {
    // replyCommentModel = model;
    parentId = model?.commentId ?? 0;
    topId = model?.parentId ?? 0;
    replyNickName = model?.creator?.nickName ?? "";
    // debugPrint("replyCommentModel: $replyCommentModel");
    debugPrint("parentId: $parentId");
    debugPrint("topId: $topId");
    debugPrint("replyNickName: $replyNickName");
    update();
  }

  Future<void> replyComment() async {
    if (isReplying) {
      return;
    }

    isReplying = true;

    if (textEditingController.text.isEmpty) {
      parentId = 0;
      topId = 0;
      replyNickName = "";
      focusNode.unfocus();
    }

    try {
      final s = await httpInstance.post(
          url: "video/saveComment",
          body: {
            "videoId": videoId,
            "content": textEditingController.text,
            "topId": topId,
            "parentId": parentId,
          },
          complete: VideoCommentCellModel.fromJson);
      isReplying = false;
      if (s != null) {
        SmartDialog.showToast("评论成功,请等待审核!", alignment: Alignment.center);
        textEditingController.clear();
        focusNode.unfocus();
        // replyCommentModel = null;
        update();
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<List<VideoCommentCellModel>> getReplyList({
    required int page,
    required int pageSize,
    required int commentId,
  }) async {
    return await httpInstance.get(
      url: "video/commentList",
      queryMap: {
        "page": page,
        "pageSize": pageSize,
        "videoId": videoId,
        "commentId": commentId,
      },
      complete: VideoCommentCellModel.fromJson,
    );
  }
}
