import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

class CommunityDistrictButtonView extends StatelessWidget {
  CommunityDistrictButtonView({super.key, required this.type});

  final int type;

  final List<String> titles = ['成人漫画', '同城约炮', '成人游戏', '在线裸聊'];

  final List<String> images = [
    AppImagePath.community_ic_comics,
    AppImagePath.community_ic_tong_cheng,
    AppImagePath.community_ic_game,
    AppImagePath.community_ic_luo_liao,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Image.asset(
          images[type - 1],
          width: 78.w,
          height: 45.w,
        ),
        Text(
          titles[type - 1],
          style: TextStyle(
            color: COLOR.white,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 6.w),
      ],
    ).onOpaqueTap(() {
      switch (type) {
        case 1:
          // AI去衣
          // Get.toAiHome();
          Get.toNamed(Routes.comicsList);
          break;
        case 2:
          // 同城约炮
          Get.toNamed(Routes.cityMeet);
          break;
        case 3:
          // 成人游戏
          Get.toNamed(Routes.adultGames);
          break;
        case 4:
          // 在线裸聊
          Get.toNamed(Routes.nakedChat);
          break;
      }
    });
  }
}
