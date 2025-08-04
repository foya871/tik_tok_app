import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bar/app_bar_view.dart';
import '../../../components/text_view.dart';
import '../../../utils/color.dart';

class MineBloggerAuthenticationPage extends StatelessWidget {
  const MineBloggerAuthenticationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: COLOR.color_161616,
          appBar: const AppBarView(
            titleText: '博主认证',
          ),
          body: SingleChildScrollView(
            child: ImageView(
                    src: AppImagePath.mine_blogger_authentication,
                    width: 332.w,
                    height: 734.w)
                .marginOnly(
                    top: 10.w,
                    left: 14.w,
                    right: 14.w,
                    bottom: 56.w + ScreenUtil().bottomBarHeight),
          ),
        ),
        Positioned(
            bottom: 0,
            child: Container(
              color: COLOR.color_161616,
              width: 360.w,
              height: 48.w + ScreenUtil().bottomBarHeight,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: Column(
                children: [
                  Container(
                    width: 332.w,
                    height: 40.w,
                    //
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: COLOR.hexColor("#ff004e"),
                        borderRadius: BorderRadius.circular(6.w)),
                    child: TextView(
                        text: "立即认证", fontSize: 14.w, color: COLOR.white),
                  ).onOpaqueTap(() {
                    kOnLineService();
                  })
                ],
              ),
            ))
      ],
    );
  }
}
