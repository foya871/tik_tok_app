import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/circle_image.dart';
import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

///我的界面 笔记cell(浏览记录，购买记录)
class BuyCommunityCell extends StatefulWidget {
  final CommunityModel model;

  const BuyCommunityCell({super.key, required this.model});

  @override
  State<BuyCommunityCell> createState() => _BuyCommunityCellState();
}

class _BuyCommunityCellState extends State<BuyCommunityCell> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.model.logo ?? '',
              size: 40.w,
            ).onOpaqueTap(() {}),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      '用户名用户名',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 12.w,
                      ),
                    ),
                  ],
                ),
                Text(
                  '标签/标签/标签',
                  style: TextStyle(
                    color: COLOR.color_B0B0B0,
                    fontSize: 10.w,
                  ),
                ).marginOnly(top: 5.w),
              ],
            ).marginOnly(left: 5.w),
          ],
        ),
        Row(
          children: <Widget>[
            Image.asset(
              "",
              width: 62.w,
              height: 22.w,
            ).marginOnly(right: 10.w).onOpaqueTap(() {}),
            Image.asset(
              widget.model.isAttention == true
                  ? 'AppImagePath.community_attention'
                  : 'AppImagePath.community_attention_no',
              width: 50.w,
              height: 22.w,
            ).onOpaqueTap(() {
              // communityAttention(
              //     widget.model.userId ?? 0, widget.model.isAttention ?? false);
            }),
          ],
        ),
      ],
    );
  }

  Future<void> _onTapLike() async {
    setState(() {});
  }
}
