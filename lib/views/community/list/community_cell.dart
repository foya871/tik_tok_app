import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/list/community_bottom_cell.dart';
import 'package:tik_tok_app/views/community/list/community_picture_cell.dart';
import 'package:tik_tok_app/views/community/list/community_top_cell.dart';

class CommunityCell extends StatelessWidget {
  const CommunityCell({
    super.key,
    required this.model,
    this.showNotPass = false,
    this.isNeedNotify = false,
  });

  final CommunityModel model;
  final bool showNotPass;
  final bool isNeedNotify;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CommunityTopCell(model: model, isNeedNotify: isNeedNotify)
            .marginOnly(left: 14.w, right: 14.w),
        Text(
          model.title ?? '',
          style: TextStyle(
            color: COLOR.white_80,
            fontSize: 13.w,
          ),
        ).marginOnly(left: 14.w, top: 10.w, right: 14.w),
        CommunityPictureCell(
          model: model,
        ),
        CommunityBottomCell(
          model: model,
        ).marginOnly(left: 14.w, top: 10.w, right: 14.w),
        Visibility(
          visible: showNotPass == true,
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              minHeight: 36.w,
            ),
            decoration: BoxDecoration(
              color: COLOR.white_10,
              borderRadius: BorderRadius.circular(8.w),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextView(
                text: "审核失败原因：${model.notPass}",
                color: COLOR.color_f50d4b,
                fontSize: 12.w,
              ).marginSymmetric(horizontal: 8.w, vertical: 9.w),
            ),
          ),
        ).marginOnly(top: 12.w, left: 14.w, right: 14.w),
        Divider(
          color: COLOR.color_11121d,
          thickness: 6.w,
          height: 0.w,
        ).marginOnly(top: 15.w, bottom: 10.w),
      ],
    ).onOpaqueTap(() {
      if (model.dynamicType == 4) {
        kAdjump(model.jumpUrl, null);
      }
    });
  }
}
