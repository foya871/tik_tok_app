import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../utils/color.dart';
import 'main_drawer_controller.dart';
import 'main_drawer_state.dart';

class MainDrawerPage extends StatelessWidget {
  MainDrawerPage({super.key});

  final MainDrawerController controller = Get.put(MainDrawerController());
  final MainDrawerState state = Get.find<MainDrawerController>().state;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: COLOR.color_161824,
      width: 280.w,
      height: double.infinity,
      child: SafeArea(
          child: Column(children: [
        Container(
            height: 46.w,
            width: double.infinity,
            color: COLOR.color_161824,
            child: Column(children: [
              TextView(
                  text: '快速看片',
                  fontSize: 17.w,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
              SizedBox(height: 3.w),
              TextView(
                  text: '自定义看好片 为你精准推荐',
                  fontSize: 12.w,
                  fontWeight: FontWeight.bold,
                  color: COLOR.white_60),
            ])),
        Expanded(
          child: Container(
            padding: EdgeInsets.only(left: 14.w, right: 10.w, top: 10.w),
            child: CustomScrollView(
              slivers: [
                TextView(text: '视频时长', fontSize: 16.w, color: COLOR.white)
                    .marginVertical(10.w)
                    .sliver,
                Obx(() => SliverGrid.count(
                      crossAxisCount: 3,
                      childAspectRatio: 8 / 3,
                      mainAxisSpacing: 8.w,
                      crossAxisSpacing: 8.w,
                      children: state.timeList.mapIndexed((index, item) {
                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: controller.durationTag.value == item
                                ? COLOR.color_f50d4b
                                : COLOR.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(2.w),
                          ),
                          child: TextView(
                            text: item,
                            fontSize: 12.w,
                            color: COLOR.white,
                          ),
                        ).onOpaqueTap(() {
                          controller.durationTag.value = item;
                        });
                      }).toList(),
                    )),
                SizedBox(height: 10.w).sliver,
                TextView(text: '发布时间', fontSize: 16.w, color: COLOR.white)
                    .marginVertical(10.w)
                    .sliver,
                Obx(() => SliverGrid.count(
                      crossAxisCount: 3,
                      childAspectRatio: 8 / 3,
                      mainAxisSpacing: 8.w,
                      crossAxisSpacing: 8.w,
                      children: state.dayList.mapIndexed((index, item) {
                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: controller.timeTag.value == item
                                ? COLOR.color_f50d4b
                                : COLOR.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(2.w),
                          ),
                          child: TextView(
                            text: item,
                            fontSize: 12.w,
                            color: COLOR.white,
                          ),
                        ).onOpaqueTap(() {
                          controller.timeTag.value = item;
                        });
                      }).toList(),
                    )),
                SizedBox(height: 10.w).sliver,
                Obx(() {
                  return SliverToBoxAdapter(
                    child: Container(
                      padding:
                          EdgeInsets.only(right: 10.w, top: 10.w, bottom: 10.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextView(
                              text: '视频标签', fontSize: 16.w, color: COLOR.white),
                          TextView(
                                  text:
                                      '(${controller.selectVideoTags.length}/${controller.videoTags.length - 1})',
                                  fontSize: 12.w,
                                  color: COLOR.white_60)
                              .marginLeft(5.w)
                        ],
                      ),
                    ),
                  );
                }),
                Obx(() => SliverToBoxAdapter(
                      child: Wrap(
                        spacing: 8.w,
                        runSpacing: 8.w,
                        children:
                            controller.videoTags.mapIndexed((index, item) {
                          return Container(
                            padding: EdgeInsets.only(
                                top: 7.w, bottom: 7.w, left: 8.w, right: 9.w),
                            decoration: BoxDecoration(
                              color: controller.selectVideoTags.contains(item)
                                  ? COLOR.color_f50d4b
                                  : COLOR.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(2.w),
                            ),
                            child: TextView(
                              text: item,
                              fontSize: 12.w,
                              color: COLOR.white,
                            ),
                          ).onOpaqueTap(() => controller.choiseVideoTag(item));
                        }).toList(),
                      ),
                    )),
              ],
            ),
          ),
        ),
        Container(
          height: 34.w,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  height: 34.w,
                  width: 120.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: COLOR.color_f50d4b,
                      borderRadius: BorderRadius.circular(6.w)),
                  child: TextView(
                    text: '重置',
                    color: COLOR.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.w,
                  )).onOpaqueTap(() => controller.reset()),
              Container(
                  height: 34.w,
                  width: 120.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: COLOR.color_f50d4b,
                      borderRadius: BorderRadius.circular(6.w)),
                  child: TextView(
                    text: '确定',
                    color: COLOR.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.w,
                  )).onOpaqueTap(() => controller.confirm())
            ],
          ),
        ).marginTop(10.w),
      ])),
    );
  }
}
