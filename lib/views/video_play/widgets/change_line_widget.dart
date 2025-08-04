import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../controller.dart';

class ChangeLineWidget extends StatefulWidget {
  const ChangeLineWidget({
    super.key,
    required this.controllerTag,
    required this.videoId,
    required this.onClose,
  });
  final String controllerTag;
  final int videoId;
  final void Function() onClose;

  @override
  State<ChangeLineWidget> createState() => _ChangeLineWidgetState();
}

class _ChangeLineWidgetState extends State<ChangeLineWidget> {
  late final VideoPlayByVideoIdController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(VideoPlayByVideoIdController(videoId: widget.videoId),
        tag: widget.controllerTag);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200.h,
      color: const Color(0xff212326),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  width: 35.w,
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      "选择播放线路",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xffffffff),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    widget.onClose();
                  },
                  child: Image.asset(
                    AppImagePath.player_ic_choose_line_close,
                    width: 20.w,
                  ),
                ),
                SizedBox(
                  width: 15.w,
                )
              ],
            ),
          ),
          Container(
            width: double.infinity,
            height: 1.h,
            color: const Color(0xff111316),
          ),
          SizedBox(height: 20.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Wrap(
              spacing: 10.w,
              runSpacing: 10.w,
              alignment: WrapAlignment.spaceBetween,
              runAlignment: WrapAlignment.start,
              children: [
                ...controller.lines.map(
                  (e) => GestureDetector(
                    onTap: () {
                      controller.changeLine(e);
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 100.w,
                          padding: EdgeInsets.symmetric(vertical: 5.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5.w),
                            border: Border.all(
                              color: const Color(0xffffffff).withValues(
                                  alpha:
                                      e.id == controller.cdnId.value ? 0 : 1),
                            ),
                            color: e.id == controller.cdnId.value
                                ? const Color(0xffff3c4d)
                                : Colors.transparent,
                          ),
                          child: Center(
                            child: Text(
                              e.line,
                              style: TextStyle(
                                color: const Color(0xffffffff),
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                        ),
                        if (e.vip)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Image.asset(
                              AppImagePath.player_ic_line_vip,
                              width: 24.w,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // child: GetBuilder<VideoPlayByVideoIdController>(
            //   tag: widget.controllerTag,
            //   builder: (_) {
            //     return Container();
            //   },
            // ),
          )
        ],
      ),
    );
  }
}
