import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/community/comment/comment_dialog.dart';

class CommunityBottomCell extends StatefulWidget {
  const CommunityBottomCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.model.fakeLikes = (widget.model.fakeLikes! - 1);
        } else {
          widget.model.fakeLikes = (widget.model.fakeLikes! + 1);
        }
        widget.model.isLike = !isLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Wrap(
          spacing: 5.w,
          runSpacing: 0.w,
          children: widget.model.topicList != null
              ? widget.model.topicList!.asMap().entries.map((e) {
                  return Text(
                    '#${e.value.name}',
                    style: TextStyle(
                      color: COLOR.color_FACC00,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ).onOpaqueTap(() {
                    Get.toTopicDetail(topicId: e.value.id ?? '');
                  });
                }).toList()
              : [],
        ),
        Row(
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(
                  widget.model.isLike == true
                      ? AppImagePath.community_praise
                      : AppImagePath.community_praise_no,
                  width: 20.w,
                  height: 20.w,
                ),
                Text(
                  '${widget.model.fakeLikes ?? 0}',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 12.sp,
                  ),
                ).marginOnly(left: 3.w),
              ],
            ).onOpaqueTap(() {
              communityPraise(
                  widget.model.dynamicId ?? 0, widget.model.isLike ?? false);
            }),
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_comment,
                  width: 20.w,
                  height: 20.w,
                ),
                Text(
                  Utils.numFmt(widget.model.commentNum ?? 0),
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 12.w,
                  ),
                ).marginOnly(left: 3.w),
              ],
            ).marginOnly(left: 20.w).onOpaqueTap(() {
              CommentDialog(widget.model.dynamicId ?? 0).show();
            }),
          ],
        ),
      ],
    );
  }
}
