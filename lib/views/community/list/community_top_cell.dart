import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/circle_image.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

class CommunityTopCell extends StatefulWidget {
  const CommunityTopCell({
    super.key,
    required this.model,
    required this.isNeedNotify,
  });

  final CommunityModel model;

  final bool isNeedNotify; // 主要用关注的时候，发通知，告知动态列表和用户中心的header更新关注按钮的状态

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.model.isAttention = !isAttention;
      });
      EventBusInst.fire(FollowEvent(toUserId, !isAttention));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.model.logo ?? '',
              size: 36.w,
            ).onOpaqueTap(() {
              Get.toUserPage(userId: widget.model.userId ?? 0);
            }),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.model.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 13.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    if (widget.model.cityName!.isNotEmpty)
                      Text(
                        widget.model.cityName ?? '',
                        style: TextStyle(
                          color: COLOR.white_50,
                          fontSize: 11.w,
                        ),
                      ).marginOnly(right: 5.w),
                    Text(
                      Utils.dateAgo(widget.model.checkAt ?? ''),
                      style: TextStyle(
                        color: COLOR.white_50,
                        fontSize: 11.w,
                      ),
                    ).marginOnly(right: 5.w),
                    Text(
                      '${Utils.numFmt(widget.model.fakeWatchTimes ?? 0)}浏览',
                      style: TextStyle(
                        color: COLOR.white_50,
                        fontSize: 11.w,
                      ),
                    ),
                  ],
                ).marginOnly(top: 2.w),
              ],
            ).marginOnly(left: 8.w),
          ],
        ),
        Image.asset(
          widget.model.isAttention == true
              ? AppImagePath.community_attention
              : AppImagePath.community_attention_no,
          width: 48.w,
          height: 24.w,
        ).onOpaqueTap(() {
          communityAttention(
              widget.model.userId ?? 0, widget.model.isAttention ?? false);
        }),
      ],
    );
  }
}
