import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/video_comment_cell_model/video_comment_cell_model.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';

import 'comment_cell.dart';
import 'comment_edit.dart';

class VideoCommentModule extends StatefulWidget {
  const VideoCommentModule({super.key, required this.videoId});

  final int videoId;

  @override
  State<VideoCommentModule> createState() => _VideoCommentModuleState();
}

class _VideoCommentModuleState extends State<VideoCommentModule> {
  int _page = 1;
  final _pageSize = 30;
  List<VideoCommentCellModel> commentItems = [];
  bool requesting = false;

  final refreshController = EasyRefreshController();

  VideoCommentCellModel? selectedItem;
  VideoCommentCellModel? topModel;
  final controller = TextEditingController();
  final node = FocusNode();

  @override
  void initState() {
    super.initState();
    onRefreshComments();
    node.addListener(
      () {
        // if (node.hasFocus && Get.find<UserService>().isVIP == false) {
        //   node.unfocus();
        //   permission_alert(
        //     Get.context!,
        //     desc: "会员才能评论哟!",
        //     okAction: () {
        //       Get.toNamed(Routes.vip);
        //     },
        //   );
        //   return;
        // }
      },
    );
  }

  /// 刷新
  Future<IndicatorResult> onRefreshComments() async {
    _page = 1;

    try {
      final result = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          "page": _page,
          "pageSize": _pageSize,
          "videoId": widget.videoId,
        },
        complete: VideoCommentCellModel.fromJson,
      );
      if (result is List<VideoCommentCellModel> == false) {
        return IndicatorResult.fail;
      }
      commentItems = result;
      if (mounted) {
        setState(() {});
      }
      if (result.isEmpty) {
        return IndicatorResult.none;
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  // 上拉加载更多
  Future<IndicatorResult> onLoadComments() async {
    /// 新番评论

    try {
      _page = _page + 1;
      final result = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          "page": _page,
          "pageSize": _pageSize,
          "videoId": widget.videoId,
        },
        complete: VideoCommentCellModel.fromJson,
      );
      if (result is List<VideoCommentCellModel> == false) {
        return IndicatorResult.fail;
      }
      commentItems.addAll(result);
      if (mounted) {
        setState(() {});
      }
      if (result.isEmpty) {
        return IndicatorResult.noMore;
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  void reset() {
    selectedItem = null;
    topModel = null;
    controller.text = "";
    node.unfocus();
    if (mounted) {
      setState(() {});
    }
  }

  // 添加评论
  Future addComments(String content) async {
    if (requesting) {
      return;
    }
    requesting = true;
    try {
      final result = await httpInstance.post(
          url: "video/saveComment",
          body: {
            "videoId": widget.videoId,
            "content": content,
            "topId": topModel?.commentId ?? 0,
            "parentId": selectedItem?.commentId ?? 0,
          },
          complete: VideoCommentCellModel.fromJson);
      requesting = false;
      SmartDialog.showToast("评论成功,请等待审核!", alignment: Alignment.center);
      if (result is VideoCommentCellModel == false) {
        reset();
        return;
      }
      if (topModel != null && selectedItem != null) {
        VideoCommentCellModel some =
            commentItems.firstWhere((e) => e.commentId == topModel!.commentId);
        final index = commentItems.indexOf(some);
        commentItems[index] = some.copyWith(
          replyNum: (some.replyNum ?? 0) + 1,
          // replyItems: [...?some.replyItems, result],
        );
      } else {
        if (commentItems.isEmpty) {
          commentItems.add(result);
        } else {
          commentItems.insert(0, result);
        }
      }
      reset();
    } catch (_) {
      requesting = false;
      reset();
    }
  }

  Future likeCommentAction(VideoCommentCellModel comment) async {
    ///点赞
    if (requesting) {
      return;
    }
    requesting = true;

    //长短视频
    final r = await Api.likeVideoComment(
        toLike: !comment.isLike!, commentId: comment.commentId ?? 0);
    requesting = false;
    if (r) {
      bool isLike = !comment.isLike!;
      int fakeLikes = comment.isLike! == true
          ? comment.fakeLikes! - 1
          : comment.fakeLikes! + 1;
      comment = comment.copyWith(
        isLike: isLike,
        fakeLikes: fakeLikes,
      );

      if (mounted) {
        setState(() {});
      }
    }
  }

  _buildCommentList() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
      sliver: commentItems.isEmpty
          ? SizedBox(
              width: Get.width,
              height: 250.w,
              child: const Center(child: NoData()),
            ).sliver
          : SliverList.builder(
              itemCount: commentItems.length,
              itemBuilder: (context, index) {
                return CommentCell(
                  model: commentItems[index],
                  videoId: widget.videoId,
                  // tap: (v) {
                  //   /// 回复
                  //   selectedItem = v;
                  //   topModel = v;
                  //   node.requestFocus();
                  //   if (mounted) {
                  //     setState(() {});
                  //   }
                  // },
                  // tapList: (m, m1) {
                  //   //m是顶层 m1是parent
                  //   selectedItem = m1;
                  //   topModel = m;
                  //   if (mounted) {
                  //     setState(() {});
                  //   }
                  // },
                  // likeLelvel1: (m) {
                  //   likeCommentAction(m);
                  // },
                  // likeLevel2: (m, m1) {
                  //   likeCommentAction(m1);
                  // },
                ).paddingOnly(bottom: 10.w);
              },
            ),
    );
  }

  Widget _buildTips() {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.symmetric(vertical: 10.w),
      child: Text.rich(TextSpan(children: [
        TextSpan(
            text: '*部分地区若遇视频无法播放，请尝试切换',
            style: TextStyle(color: Colors.white, fontSize: 12.w)),
        TextSpan(
            text: '移动网络或开VPN',
            style: TextStyle(color: const Color(0xffB93FFF), fontSize: 12.w)),
      ])),
    );
  }

  Widget _buildAds() {
    return InsertAd(
      adress: AdPlaceNameEnum.PLAY_WIDGET,
      height: 120.w,
      margin: EdgeInsets.only(bottom: 40.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: EasyRefresh.builder(
          onRefresh: onRefreshComments,
          onLoad: onLoadComments,
          controller: refreshController,
          childBuilder: (context, physics) => CustomScrollView(
            physics: physics,
            slivers: <Widget>[
              _buildTips().sliverBox,
              _buildAds().sliverBox,
              _buildCommentList(),
            ],
          ),
        )),
        CommentEdit(
          videoId: widget.videoId,
        ),
      ],
    );
  }
}
