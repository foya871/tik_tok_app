import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/private_chat/private_chat_message_page_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../components/text_view.dart';
import '../../../utils/color.dart';
import '../../components/base_refresh/base_refresh_widget.dart';
import '../../components/image_view.dart';
import '../../generate/app_image_path.dart';
import 'chat_message_cell_page.dart';

class PrivateChatMessagePage extends GetView<PrivateChatMessagePageController> {
  const PrivateChatMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Styles.color.bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Obx(
          () => Flex(
            direction: Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ImageView(
                  src: controller.userLogo.value,
                  width: 30.w,
                  height: 30.w,
                  borderRadius: BorderRadius.circular(50.w),
                  defaultPlace: AppImagePath.app_default_avatar),
              SizedBox(width: 8.w),
              Expanded(
                child: TextView(
                  text: controller.userName.value,
                  fontSize: 15.w,
                  color: COLOR.white,
                ),
              ),
            ],
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 1,
        shadowColor: COLOR.color_222222,
        actions: [
          Obx(
            () => Image.asset(
                    controller.attention.value == true
                        ? 'AppImagePath.community_attention'
                        : 'AppImagePath.community_attention_no',
                    width: 60.w,
                    height: 26.w)
                .onTap(() => controller.followUser()),
          ),
          SizedBox(width: 15.w),
        ],
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Column(
      children: [
        Expanded(
          child:
              GetBuilder<PrivateChatMessagePageController>(builder: (context) {
            return BaseRefreshWidget(
              controller,
              child: ListView.builder(
                shrinkWrap: true,
                reverse: true,
                itemCount: controller.messageList.length,
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.w),
                itemBuilder: (context, index) {
                  return ChatMessageCellPage(
                      model: controller.messageList[index]);
                },
              ),
            ).onOpaqueTap(() => controller.focusNode.unfocus());
          }),
        ),
        _buildInputTextBottomView(),
      ],
    );
  }

  _buildInputTextBottomView() {
    void showPicker() {
      if (kIsWeb) {
        controller.pickImage(3);
        return;
      }
      controller.pickImage(1);
    }

    return ValueListenableBuilder(
        valueListenable: controller.showInputText,
        builder: (context, value, child) {
          return Container(
            padding: EdgeInsets.symmetric(
                horizontal: !value ? 12.w : 8.w, vertical: 9.w),
            width: double.infinity,
            height: !value ? 60.w : 100.w,
            color: !value ? Colors.transparent : Colors.white,
            child: Column(
              children: [
                Visibility(
                  visible: !value,
                  maintainState: true,
                  child: Container(
                    width: double.infinity,
                    height: 42.w,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.w),
                      color: COLOR.color_222222,
                    ),
                    child: Flex(
                      direction: Axis.horizontal,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextView(
                            text: "发送消息10金币一条",
                            fontSize: 13.w,
                            color: COLOR.color_666666),
                        Image.asset(AppImagePath.app_default_message_send,
                            width: 26.w, height: 26.w),
                      ],
                    ),
                  ).onOpaqueTap(() {
                    controller.showInputText.value = true;
                    controller.focusNode.requestFocus();
                  }),
                ),
                Visibility(
                  visible: value,
                  maintainState: true,
                  child: Flex(
                    direction: Axis.horizontal,
                    children: [
                      Expanded(
                        child: Container(
                          width: 262.w,
                          height: 80.w,
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.w),
                            color: COLOR.color_EEEEEE,
                          ),
                          child: Flex(
                            direction: Axis.horizontal,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ValueListenableBuilder(
                                    valueListenable: controller.defaultText,
                                    builder: (context, value, child) {
                                      return TextField(
                                        focusNode: controller.focusNode,
                                        controller:
                                            controller.sendTextController,
                                        maxLines: null,
                                        keyboardType: TextInputType.multiline,
                                        style: TextStyle(
                                          color: COLOR.color_333333,
                                          fontSize: 14.w,
                                        ),
                                        decoration: InputDecoration(
                                            contentPadding:
                                                EdgeInsets.only(left: 13.w),
                                            hintText: value,
                                            hintStyle: TextStyle(
                                              color: COLOR.color_666666,
                                              fontSize: 14.w,
                                            ),
                                            enabledBorder:
                                                const UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: Color.fromRGBO(
                                                            0, 0, 0, 0))),
                                            focusedBorder:
                                                const UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: Color.fromRGBO(
                                                            0, 0, 0, 0)))),
                                        onSubmitted: (value) {
                                          controller.params.content = value;
                                        },
                                      );
                                    }),
                              ),
                              // Image.asset(
                              //     AppImagePath.mine_img_chatmessage_pic,
                              //     width: 25.w,
                              //     height: 23.w).onTap(()=> showPicker()),
                              SizedBox(width: 14.w),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 13.w),
                      Container(
                        width: 58.w,
                        height: 34.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: COLOR.color_ff004e,
                          borderRadius: BorderRadius.circular(17.w),
                        ),
                        child: TextView(
                            text: "发送",
                            fontSize: 16.w,
                            color: COLOR.white,
                            fontWeight: FontWeight.w600),
                      ).onTap(() => controller.sendMessage()),
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
