import 'package:tik_tok_app/utils/enum.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/circle_image.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';

class ShortComplaintAndShareBottomSheet extends AbstractBottomSheet {
  final int userId;
  final UserAndVideoComplaintType type;
  ShortComplaintAndShareBottomSheet({required this.userId, required this.type});
  @override
  Widget build() => _Widget(userId, type);
}

class _Widget extends StatelessWidget {
  final int userId;
  final UserAndVideoComplaintType type;
  const _Widget(this.userId, this.type);
  Widget _buildTitleRow() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: 24.w),
          Text(
            '分享给朋友',
            style: TextStyle(
                color: COLOR.white,
                fontSize: 14.w,
                fontWeight: FontWeight.w500),
          ),
          Image.asset(
            AppImagePath.short_close_dialog_black,
            width: 24.w,
            height: 24.w,
          ).onTap(Get.back),
        ],
      );

  Widget _buildOneBtn(String icon, String text, VoidCallback onTap) =>
      Column(children: [
        CircleImage.asset(icon, size: 55.w),
        8.verticalSpaceFromWidth,
        Text(
          text,
          style: TextStyle(fontSize: 13.w, color: COLOR.white),
        )
      ]).onOpaqueTap(() {
        Get.back();
        onTap();
      });

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.only(top: 15.w, left: 14.w, right: 14.w),
        decoration: BoxDecoration(
            color: COLOR.color_262626,
            borderRadius: Styles.borderRadius.top(12.w)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildTitleRow(),
            37.verticalSpaceFromWidth,
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildOneBtn(AppImagePath.short_complaint, '投诉', () {}),
                66.horizontalSpace,
                _buildOneBtn(AppImagePath.short_share_2, '分享', Get.toShare),
              ],
            ),
            50.verticalSpaceFromWidth,
          ],
        ),
      );
}
