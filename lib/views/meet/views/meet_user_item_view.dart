import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/model/meet/meet_user_list_model.dart';
import 'package:tik_tok_app/utils/extension.dart';

class MeetUserItemView extends StatelessWidget {
  const MeetUserItemView({super.key, required this.user});

  final dynamic user;

  @override
  Widget build(BuildContext context) {
    return AppBgView(
        backgroundColor: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageView(
              src: getUrl(),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6.w),
                topRight: Radius.circular(6.w),
              ),
              height: 200.w,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            10.verticalSpace,
            TextView(
              text: getName(),
              fontSize: 14.w,
              color: Colors.white,
              maxLines: 1,
            ).paddingHorizontal(9.w),
            4.verticalSpace,
            TextView(
              text: getCityName(),
              fontSize: 13.w,
              color: Colors.white.withValues(alpha: 0.6),
            ).paddingHorizontal(9.w),
          ],
        ));
  }

  String getUrl() {
    if (user is MeetUserListModel) {
      final MeetUserListModel meetUser = user;
      return meetUser.logo ?? '';
    } else if (user is AdvertisementInfos) {
      return user.adImage;
    }
    return "";
  }

  String getName() {
    if (user is MeetUserListModel) {
      return user.nickName ?? "";
    } else if (user is AdvertisementInfos) {
      return user.adName;
    }
    return "";
  }

  String getCityName() {
    if (user is MeetUserListModel) {
      return user.cityName ?? "";
    } else if (user is AdvertisementInfos) {
      return "广告";
    }
    return "";
  }
}
