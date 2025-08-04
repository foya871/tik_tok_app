import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/search/chit_chat_list_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

class CommunityChatCell extends StatelessWidget {
  const CommunityChatCell({
    super.key,
    required this.model,
  });

  final ChitChatListModel model;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: <Widget>[
        Container(
          width: double.infinity,
          height: 80.w,
          decoration: BoxDecoration(
            color: COLOR.white_10,
            borderRadius: Styles.borderRadius.s,
          ),
          child: Padding(
            padding: EdgeInsets.all(5.w),
            child: Row(
              children: <Widget>[
                ImageView(
                  src: model.roomLogo ?? '',
                  width: 119.w,
                  height: 68.w,
                  borderRadius: Styles.borderRadius.s,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        model.roomName ?? '',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 14.w,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      Text(
                        '已加入 ${model.roomTotalNum}/${model.maximumNum}',
                        style: TextStyle(
                          color: COLOR.white_60,
                          fontSize: 12.w,
                        ),
                      ).marginOnly(top: 2.w),
                      Text(
                        model.newMessage ?? '',
                        style: TextStyle(
                          color: COLOR.white_80,
                          fontSize: 12.w,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ).marginOnly(top: 2.w),
                    ],
                  ).marginOnly(left: 5.w, top: 5.w),
                ),
              ],
            ),
          ),
        ),
        if (model.official == true)
          Image.asset(
            AppImagePath.community_official,
            width: 40.w,
            height: 28.w,
          ),
      ],
    ).marginOnly(left: 14.w, right: 14.w, bottom: 8.w).onOpaqueTap(() {
      if (model.roomId == null || model.userId == null) {
        return;
      }
      Get.toGroupChat(
          roomId: model.roomId!,
          roomName: model.roomName ?? "",
          groupOwnerId: model.userId!);
    });
  }
}
