import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/model/picture_cell_model/picture_cell_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../services/user_service.dart';
import '../../utils/color.dart';
import 'not_vip_tips_dialog.dart';

class PictureCell extends StatelessWidget {
  const PictureCell({super.key, required this.picture});

  final PictureCellModel picture;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 109 / 168,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
              child: Stack(
            children: [
              Positioned.fill(
                  child: ImageView(
                src: picture.coverImg ?? '',
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(8.r),
              )),
              Positioned(
                  bottom: 4.h,
                  right: 4.h,
                  child: Container(
                    height: 16.h,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(8.h),
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    child: Text(
                      "${picture.imgNum}张",
                      style: TextStyle(fontSize: 11.sp, color: Colors.white),
                    ),
                  ))
            ],
          )),
          Container(
            margin: EdgeInsets.only(top: 6.h),
            child: Text(
              picture.title ?? "",
              style: TextStyle(
                color: COLOR.white,
                fontSize: 13.w,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      Get.toPortrayPlay(portrayPicId: picture.portrayPicId ?? 0);
    });
  }
}
