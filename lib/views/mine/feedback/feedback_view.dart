import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/upload/upload_image_view.dart';
import 'package:tik_tok_app/views/mine/feedback/widgets/faq_item.dart';

import '../../../components/diolog/dialog.dart';
import '../../../utils/color.dart';
import 'feedback_logic.dart';

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FeedbackLogic>(
      init: FeedbackLogic(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: COLOR.color_161824,
          appBar: AppBar(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.white10,
              titleTextStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
              title: const Text('帮助反馈')),
          body: Column(
            children: [
              const Divider(height: 1, color: Colors.white10),
              Expanded(
                  child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    SliverToBoxAdapter(
                      child: _buildInputCell(context, controller),
                    ),
                    SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Text(
                            '意见反馈',
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16.sp,
                                color: Colors.white),
                          ),
                          Text(
                            '（最多上传9张，最大每张5M以内）',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12.sp,
                                color: Colors.white60),
                          )
                        ],
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: 4.h.verticalSpace,
                    ),
                    SliverToBoxAdapter(
                      child: UploadImageView(
                        imageSize: 106,
                        spacing: 7,
                        onSuccessCallback: (List<String> list) async {
                          controller.localPicList = list;
                          controller.update();
                        },
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: 14.h.verticalSpace,
                    ),
                    SliverToBoxAdapter(
                      child: GestureDetector(
                        onTap: () {
                          controller.onSubmit(context);
                        },
                        child: Container(
                          height: 42.h,
                          width: 332.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: COLOR.color_f50b4c,
                              borderRadius: BorderRadius.circular(6)),
                          child: Text(
                            '提交',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: 20.h.verticalSpace,
                    ),
                    SliverToBoxAdapter(
                      child: Text(
                        '常见问题',
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16.sp,
                            color: Colors.white),
                      ),
                    ),
                    SliverList.builder(
                      itemBuilder: (context, int index) {
                        final item = faqItems[index];
                        return FaqsItem(
                          index: index,
                          item: item,
                        );
                      },
                      // separatorBuilder: (_, __) => 20.h.verticalSpace,
                      itemCount: faqItems.length,
                    ),
                    SliverToBoxAdapter(
                      child: 20.h.verticalSpace,
                    ),
                  ],
                ),
              ))
            ],
          ),
        );
      },
    );
  }

  Widget _buildInputCell(BuildContext context, FeedbackLogic controller) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      height: 208.h,
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: TextField(
        enabled: true,
        textAlignVertical: TextAlignVertical.center,
        controller: controller.inputFeedback,
        onChanged: (text) {
          if (text.length > 500) {
            showToast('最多输入500个字');
          }
        },
        autofocus: true,
        // maxLength: 500,
        maxLines: 11,
        maxLengthEnforcement: MaxLengthEnforcement.none,
        style: const TextStyle(
          fontSize: 14.0,
          color: Colors.white,
          textBaseline: TextBaseline.alphabetic,
        ),
        cursorColor: Colors.white70,
        decoration: const InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.zero,
            border: InputBorder.none,
            hintText: '请描述您在使用中遇到的问题',
            hintMaxLines: 1,
            hintStyle: TextStyle(
              fontSize: 14.0,
              color: Colors.white60,
              textBaseline: TextBaseline.alphabetic,
            )),
      ),
    );
  }
}
