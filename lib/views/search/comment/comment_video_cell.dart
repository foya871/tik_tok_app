import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/circle_image.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/comment/comment_dynamic_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/utils.dart';

import '../../../model/comment/comment_model.dart';

class CommentVideoCell extends StatefulWidget {
  const CommentVideoCell({
    super.key,
    required this.model,
  });

  final CommentModel model;

  @override
  State createState() => _CommentCellState();
}

class _CommentCellState extends State<CommentVideoCell> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage(
              url: widget.model.logo ?? '',
              size: 36.w,
            ),
            Text(
              widget.model.nickName ?? '',
              style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 14.w,
                fontWeight: FontWeight.w600,
              ),
            ).marginOnly(left: 8.w),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              widget.model.content ?? '',
              style: TextStyle(
                color: COLOR.color_666666,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: <Widget>[
                Container(
                  height: 26.w,
                  decoration: BoxDecoration(
                    color: COLOR.color_EEEEEE,
                    borderRadius: BorderRadius.circular(12.w),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 12.w, right: 12.w),
                    child: Row(
                      children: <Widget>[
                        Text(
                          widget.model.replyNum! > 0
                              ? '${widget.model.replyNum}回复'
                              : '回复',
                          style: TextStyle(
                            color: COLOR.color_666666,
                            fontSize: 12.w,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_arrow_right,
                          width: 12.w,
                          height: 12.w,
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  Utils.dateAgo(widget.model.createdAt ?? ''),
                  style: TextStyle(
                    color: COLOR.color_999999,
                    fontSize: 12.w,
                  ),
                ).marginOnly(left: 10.w),
              ],
            ).marginOnly(top: 8.w),
          ],
        ).marginOnly(left: 44.w, top: 4.w),
      ],
    ).marginOnly(left: 15.w, right: 15.w, bottom: 15.w);
  }
}
