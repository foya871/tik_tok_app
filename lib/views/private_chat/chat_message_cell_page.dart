import 'package:tik_tok_app/model/chat_message_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../components/image_view.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../utils/color.dart';
import '../../utils/utils.dart';

class ChatMessageCellPage extends StatelessWidget {
  final ChatMessageModel model;

  const ChatMessageCellPage({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15.w),
      child: model.msgType == 1
          ? _itemViewOneText()
          : model.msgType == 2
              ? _itemViewTwoImg()
              : model.msgType == 4
                  ? _itemViewFourText()
                  : _itemViewFiveImg(),
    );
  }

  _itemViewOneText() {
    return Column(
      children: [
        Visibility(
          visible: model.showDate == true,
          child: Center(
            child: Container(
                margin: EdgeInsets.only(bottom: 14.w),
                child: TextView(
                    text: Utils.dateFmt(
                        model.createdAt!, ["yyyy", '-', 'mm', '-', 'dd']),
                    fontSize: 12.w,
                    color: COLOR.color_999999)),
          ),
        ),
        Flex(
          direction: Axis.horizontal,
          children: [
            ImageView(
                src: model.sendLogo ?? "",
                width: 40.w,
                height: 40.w,
                borderRadius: BorderRadius.circular(50.w),
                defaultPlace: AppImagePath.app_default_avatar),
            // .onTap(() => Get.toBloggerDetail(userId: model.sendUserId ?? 0)),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TextView(
                //     text: model.sendNickName ?? "",
                //     fontSize: 12.w,
                //     color: COLOR.color_999999),
                IntrinsicWidth(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: 50.w,
                      minHeight: 36.w,
                      maxWidth: 220.w,
                    ),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.w),
                        color: COLOR.color_222222,
                      ),
                      child: Center(
                        child: TextView(
                            text: model.content ?? "",
                            fontSize: 13.w,
                            color: COLOR.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  _itemViewTwoImg() {
    return Column(
      children: [
        Visibility(
          visible: model.showDate == true,
          child: Center(
            child: Container(
                margin: EdgeInsets.only(bottom: 14.w),
                child: TextView(
                    text: Utils.dateFmt(
                        model.createdAt!, ["yyyy", '-', 'mm', '-', 'dd']),
                    fontSize: 12.w,
                    color: COLOR.color_999999)),
          ),
        ),
        Flex(
          direction: Axis.horizontal,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageView(
                src: model.sendLogo ?? "",
                width: 50.w,
                height: 50.w,
                borderRadius: BorderRadius.circular(50.w),
                defaultPlace: AppImagePath.app_default_avatar),
            // .onTap(() => Get.toBloggerDetail(userId: model.sendUserId ?? 0)),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TextView(
                  //     text: model.sendNickName ?? "",
                  //     fontSize: 12.w,
                  //     color: COLOR.color_999999),
                  ListView.builder(
                      shrinkWrap: true,
                      itemCount: model.imgs?.length,
                      padding: EdgeInsets.only(top: 4.w),
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.only(bottom: 10.w),
                          child: ImageView(
                            src: model.imgs?[index] ?? "",
                            width: 160.w,
                            borderRadius: BorderRadius.circular(8.w),
                            defaultPlace:
                                AppImagePath.app_default_placeholder_v,
                          ),
                          // .onTap(() => Get.toImageViewer(model.imgs!)),
                        );
                      }),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  _itemViewFourText() {
    return Column(
      children: [
        Visibility(
          visible: model.showDate == true,
          child: Center(
            child: Container(
                margin: EdgeInsets.only(bottom: 14.w),
                child: TextView(
                    text: Utils.dateFmt(
                        model.createdAt!, ["yyyy", '-', 'mm', '-', 'dd']),
                    fontSize: 12.w,
                    color: COLOR.color_999999)),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // TextView(
                    //     text: model.sendNickName ?? "",
                    //     fontSize: 12.w,
                    //     color: COLOR.color_999999),
                    IntrinsicWidth(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minWidth: 50.w,
                          minHeight: 36.w,
                          maxWidth: 220.w,
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 14.w, vertical: 8.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.w),
                            color: COLOR.hexColor("#0081ef"),
                          ),
                          child: Center(
                            child: TextView(
                                text: model.content ?? "",
                                fontSize: 15.w,
                                color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              ImageView(
                  src: model.sendLogo ?? "",
                  width: 50.w,
                  height: 50.w,
                  borderRadius: BorderRadius.circular(50.w),
                  defaultPlace: AppImagePath.app_default_avatar),
            ],
          ),
        ),
      ],
    );
  }

  _itemViewFiveImg() {
    return Column(
      children: [
        Visibility(
          visible: model.showDate == true,
          child: Center(
            child: Container(
                margin: EdgeInsets.only(bottom: 14.w),
                child: TextView(
                    text: Utils.dateFmt(
                        model.createdAt!, ["yyyy", '-', 'mm', '-', 'dd']),
                    fontSize: 12.w,
                    color: COLOR.color_999999)),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Flex(
            direction: Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // TextView(
                    //     text: model.sendNickName ?? "",
                    //     fontSize: 12.w,
                    //     color: COLOR.color_999999),
                    ListView.builder(
                        shrinkWrap: true,
                        itemCount: model.imgs?.length,
                        padding: EdgeInsets.only(top: 4.w),
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.only(bottom: 10.w),
                            child: ImageView(
                              src: model.imgs?[index] ?? "",
                              width: 160.w,
                              borderRadius: BorderRadius.circular(8.w),
                              defaultPlace:
                                  AppImagePath.app_default_placeholder_v,
                            ),
                            // .onTap(() => Get.toImageViewer(model.imgs!)),
                          );
                        }),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              ImageView(
                  src: model.sendLogo ?? "",
                  width: 50.w,
                  height: 50.w,
                  borderRadius: BorderRadius.circular(50.w),
                  defaultPlace: AppImagePath.app_default_avatar),
            ],
          ),
        ),
      ],
    );
  }
}
