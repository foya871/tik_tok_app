import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/meet/meet_user_list_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/meet/views/meet_user_item_view.dart';
import 'package:tik_tok_app/views/nakedChat/naked_chat_controller.dart';

class NakedChatPage extends GetView<NakedChatController> {
  const NakedChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: const TextView(text: "在线裸聊"),
        bottom: PreferredSize(
            preferredSize: const Size(0, 0),
            child: Divider(
              color: Colors.white.withValues(alpha: 0.1),
            )),
        actions: [
          Row(
            children: [
              TextView(
                text: "城市",
                fontSize: 14.w,
                color: Colors.white,
              ),
              2.horizontalSpace,
              ImageView(
                src: AppImagePath.meet_location,
                width: 16.w,
                height: 16.w,
              )
            ],
          ).onOpaqueTap(() async {
            var result = await Get.toNamed(Routes.citySelect);
            if (result != null) {
              controller.cityName = result["name"];
              controller.fetchUserList(true);
            }
          }),
          14.horizontalSpace
        ],
      ),
      body: Obx(() => controller.users.isEmpty
          ? const NoData()
          : EasyRefresh(
              onLoad: () => controller.fetchUserList(false),
              onRefresh: () => controller.fetchUserList(true),
              child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: controller.users.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8.w,
                    crossAxisSpacing: 6.w,
                    childAspectRatio: 163 / 260,
                  ),
                  itemBuilder: (context, index) {
                    return MeetUserItemView(
                      user: controller.users[index],
                    ).onOpaqueTap(() {
                      final user = controller.users[index];
                      if (user is MeetUserListModel) {
                        Get.toNakedChatDetail(meetUserId: user.meetUserId ?? 0);
                      }
                    });
                  }).paddingHorizontal(14.w),
            )),
    );
  }
}
