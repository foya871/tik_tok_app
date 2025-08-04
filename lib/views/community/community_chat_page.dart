import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/modules/specials/module.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';
import 'package:tik_tok_app/views/community/chat/community_chat_list_page.dart';

class CommunityChatPage extends StatelessWidget {
  CommunityChatPage({super.key});

  final controller = Get.find<CommunityPageController>();

  _buildAd() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
      child: const SpecialsModule(),
    ).sliver;

    // return Obx(() {
    //   return controller.ads.isNotEmpty
    //       ? Wrap(
    //               spacing: 30.w,
    //               runSpacing: 12.w,
    //               children: controller.ads.asMap().entries.map((e) {
    //                 var model = e.value;
    //                 return Column(
    //                   children: <Widget>[
    //                     CircleImage.network(
    //                       model.icon ?? '',
    //                       size: 54.w,
    //                     ),
    //                     Text(
    //                       model.name!.length > 4
    //                           ? '${model.name!.substring(0, 4)}...'
    //                           : model.name ?? '',
    //                       style: TextStyle(
    //                         color: COLOR.white,
    //                         fontSize: 13.w,
    //                       ),
    //                       maxLines: 1,
    //                     ).marginOnly(top: 6.w),
    //                   ],
    //                 ).onOpaqueTap(() {
    //                   final params = {'adId': model.id, 'type': 2};
    //                   if (model.link!.startsWith(urlPrefix)) {
    //                     //跳内部
    //                     jumpInternalAddress(model.link!);
    //                   } else {
    //                     jumpExternalAddress(model.link!, params);
    //                   }
    //                 });
    //               }).toList())
    //           .marginOnly(left: 25.w, top: 10.w, bottom: 10.w)
    //           .sliver
    //       : const SizedBox.shrink().sliver;
    // });
  }

  _buildGroupChat() {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '我的群聊',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: <Widget>[
                Text(
                  '更多',
                  style: TextStyle(
                    color: COLOR.color_999999,
                    fontSize: 13.w,
                  ),
                ),
                Image.asset(
                  AppImagePath.community_arrow_right,
                  width: 14.w,
                  height: 14.w,
                ),
              ],
            ).onOpaqueTap(() {
              Get.toNamed(Routes.myGroupChat);
            }),
          ],
        ).marginOnly(left: 14.w, top: 10.w, right: 14.w),
        Obx(() {
          return controller.chatRooms.isNotEmpty
              ? SizedBox(
                  width: double.infinity,
                  height: 67.w,
                  child: ListView.builder(
                      padding: EdgeInsets.all(0.w),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Container(
                          width: 248.w,
                          height: 67.w,
                          decoration: BoxDecoration(
                            color: COLOR.white_10,
                            borderRadius: Styles.borderRadius.s,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(5.w),
                            child: Row(
                              children: <Widget>[
                                ImageView(
                                  src: controller.chatRooms[index].roomLogo ??
                                      '',
                                  width: 100.w,
                                  height: 57.w,
                                  borderRadius: Styles.borderRadius.s,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        controller.chatRooms[index].roomName ??
                                            '',
                                        style: TextStyle(
                                          color: COLOR.white,
                                          fontSize: 13.w,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      Text(
                                        '已加入 ${controller.chatRooms[index].roomTotalNum}/${controller.chatRooms[index].maximumNum}',
                                        style: TextStyle(
                                          color: COLOR.white_60,
                                          fontSize: 11.w,
                                        ),
                                      ).marginOnly(top: 2.w),
                                      Text(
                                        controller
                                                .chatRooms[index].newMessage ??
                                            '',
                                        style: TextStyle(
                                          color: COLOR.white_80,
                                          fontSize: 11.w,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ).marginOnly(top: 2.w),
                                    ],
                                  ).marginOnly(left: 5.w),
                                ),
                              ],
                            ),
                          ),
                        ).marginOnly(right: 8.w).onOpaqueTap(() {
                          final room = controller.chatRooms[index];
                          if (room.roomId == null || room.userId == null) {
                            return;
                          }
                          Get.toGroupChat(
                              roomId: room.roomId!,
                              roomName: room.roomName ?? "",
                              groupOwnerId: room.userId!);
                        });
                      }),
                ).marginOnly(left: 14.w, top: 10.w)
              : const SizedBox.shrink();
        }),
      ],
    ).sliver;
  }

  _buildTabBar() {
    var indicatorColor = COLOR.color_f50b4c;
    var selectedColor = COLOR.white;
    var unselectedColor = COLOR.white_60;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 16.w,
      fontWeight: FontWeight.w500,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 16.w,
      fontWeight: FontWeight.w400,
    );

    return SizedBox(
      height: 30.w,
      child: Container(
        alignment: Alignment.centerLeft,
        margin: EdgeInsets.only(left: 14.w),
        child: TabBar(
          controller: controller.chatTabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelStyle: selectedStyle,
          unselectedLabelStyle: unselectedStyle,
          indicatorColor: indicatorColor,
          dividerHeight: 0,
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.only(right: 24.w),
          indicator: EasyFixedIndicator(
            color: indicatorColor,
            width: 20.w,
            height: 3.w,
          ),
          tabs: const [
            Tab(text: '人气最高'),
            Tab(text: '最新创建'),
          ],
        ),
      ),
    ).marginOnly(top: 20.w).sliver;
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.chatTabController,
      children: [
        const CommunityChatListPage(
          dataType: 1,
          loadType: 1,
        ).marginOnly(top: 10.w), // 人气最高
        const CommunityChatListPage(
          dataType: 2,
          loadType: 2,
        ).marginOnly(top: 10.w), // 最新创建
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return <Widget>[
          _buildAd(),
          _buildGroupChat(),
          _buildTabBar(),
        ];
      },
      body: _buildTabBarView(),
    );
  }
}
