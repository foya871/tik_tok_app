import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/mine/my_follow/my_follow_controller.dart';

import '../../../components/app_bar/app_bar_view.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data_list_view.dart';
import '../../../components/text_view.dart';
import '../../../event_bus/event_bus.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/mine/fans_follower_model.dart';
import '../../../utils/color.dart';

class MyFollowPage extends StatefulWidget {
  const MyFollowPage({super.key});

  @override
  State<MyFollowPage> createState() => _MyFollowPageState();
}

class _MyFollowPageState extends State<MyFollowPage> {
  final MyFollowController controller = Get.put(MyFollowController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarView(
        titleText: '粉丝',
      ),
      body: _buildFollowList(),
    );
  }

  _buildFollowList() {
    return Obx(() {
      return BaseRefreshSimpleWidget(
        controller,
        child: NoDataListView.separated(
          itemBuilder: (BuildContext context, int index) {
            return _buildFolloerCell(controller.data[index], index);
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 6.w);
          },
          itemCount: controller.data.length,
          noData: controller.dataInited,
          // emptyWidget: const NoData(),
        ),
      );
    });
  }

  Widget _buildFolloerCell(FansFollowerModel model, int index) {
    return Container(
      height: 56.w,
      width: double.infinity,
      margin: EdgeInsets.only(top: 10.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        children: [
          ImageView(
            src: model.logo ?? "",
            width: 56.w,
            height: 56.w,
            fit: BoxFit.cover,
            defaultPlace: AppImagePath.app_default_avatar,
            borderRadius: BorderRadius.circular(28.w),
          ).onTap(() {
            // Get.toBloggerDetail(userId: model.userId ?? 0);
          }),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: "${model.nickName}",
                  fontSize: 14.w,
                  color: COLOR.white,
                  fontWeight: FontWeight.w500,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextView(
                      text: "${model.totalNum}部作品",
                      fontSize: 12.w,
                      color: COLOR.color_999999,
                    ),
                  ],
                )
              ],
            ).marginLeft(9.w),
          ),
          _followButton(model, index),
        ],
      ),
    );
  }

  Widget _followButton(FansFollowerModel model, int index) {
    final isAttention = model.attentionHe ?? false;
    return GestureDetector(
        onTap: () async {
          print('点击关注');
          // SmartDialog.showLoading(msg: '操作中...');
          if (isAttention) {
            // 取消关注
            await controller.follwersCancel(
                toUserId: model.userId ?? 0, attention: true);
            EventBusInst.fire(FollowEvent(model.userId ?? 0, false));
          } else {
            await controller.follwersCancel(
                toUserId: model.userId ?? 0, attention: false);
            EventBusInst.fire(FollowEvent(model.userId ?? 0, true));
          }
          controller.data[index].attentionHe = !isAttention;
          // SmartDialog.dismiss();
          setState(() {});
        },
        child: Container(
          width: 62.w,
          height: 28.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color:
                  isAttention ? COLOR.color_313131 : COLOR.hexColor('#E42D4A'),
              borderRadius: BorderRadius.circular(5.w)),
          child: TextView(
              text: isAttention ? "已关注" : '关注',
              fontSize: 13.w,
              color: Colors.white),
        ));
  }
}
