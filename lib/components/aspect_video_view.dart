import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import '../assets/styles.dart';
import '../model/video_base_model.dart';
import '../utils/color.dart';
import '../utils/utils.dart';
import 'image_view.dart';

///视频封面通用组件
class AspectVideoView extends StatelessWidget {
  final VideoBaseModel item;
  final double width;
  final double height;
  const AspectVideoView({
    super.key,
    required this.item,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: width,
          height: height,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: ImageView(
                  src: item.hCover,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(8.w),
                ),
              ),
              Positioned(
                bottom: 0.0,
                left: 0,
                right: 0,
                child: Container(
                  height: 26.w,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: AssetImage(AppImagePath.icons_ic_gradient),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8.w),
                        bottomRight: Radius.circular(8.w)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${Utils.numFmtCh(item.fakeWatchNum ?? 0)}次观看',
                        style: kTextStyle(Colors.white, fontsize: 11.w),
                      ),
                      Text(
                        Utils.secondsToTime(item.playTime ?? 0),
                        style: kTextStyle(Colors.white, fontsize: 12.w),
                      ),
                    ],
                  ).paddingOnly(left: 5.w, right: 5.w),
                ),
              )
            ],
          ),
        ),
        SizedBox(height: 5.w),
        SizedBox(
          width: 162.w,
          child: Text(
            item.title ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: kTextStyle(COLOR.white, fontsize: 13.w),
          ),
        )
      ],
    );
  }
}
