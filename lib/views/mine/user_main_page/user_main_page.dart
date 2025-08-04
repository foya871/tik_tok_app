import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/model/user/user_info_model.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/mine/user_main_page/user_list_dynamic/user_list_dynamic_view.dart';
import 'package:tik_tok_app/views/mine/user_main_page/user_list_video/user_list_video_view.dart';
import 'package:tik_tok_app/views/mine/user_main_page/user_main_page_controller.dart';

import '../../../components/rating_star/simple_star_rating.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

class UserMainPage extends StatelessWidget {
  late final UserMainPageController controller;

  final int userId;

  UserMainPage({super.key, required this.userId})
      : controller = Get.put(UserMainPageController(userId), tag: '$userId');

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        builder: (controller) {
          return Scaffold(
              backgroundColor: COLOR.color_161824,
              body: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    SliverAppBar(
                      backgroundColor: COLOR.color_161824,
                      elevation: 0,
                      pinned: true,
                      toolbarHeight: 0,
                      expandedHeight: kToolbarHeight + 170.w + 120.w - 10.w,
                      flexibleSpace: FlexibleSpaceBar(
                          background: Stack(children: [
                        //背景
                        const Positioned(
                          left: 0,
                          top: 0,
                          right: 0,
                          child: ImageView(src: AppImagePath.mine_top_bg),
                        ),
                        //返回按钮
                        Positioned(
                          top: MediaQuery.of(context).padding.top + 6.w,
                          left: 0,
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            behavior: HitTestBehavior.opaque,
                            child: Container(
                              padding: EdgeInsets.all(14.w),
                              alignment: Alignment.centerLeft,
                              child: Image.asset(
                                AppImagePath.mine_user_icon_user_top_back,
                                width: 16.w,
                                height: 16.w,
                              ),
                            ),
                          ),
                        ),
                        //头像和昵称
                        Positioned(
                          top: kToolbarHeight + 80.w,
                          child: _buildUserPageHeaderView(),
                        ),
                        // 获赞作品评分
                        Positioned(
                            top: kToolbarHeight + 170.w,
                            left: 0,
                            right: 0,
                            height: 120.w,
                            child: _buildUserInfoView()),
                      ])),

                      // 底部tabbar
                      bottom: PreferredSize(
                          preferredSize: Size.fromHeight(44.w),
                          child: Container(
                            color: COLOR.color_161824,
                            height: 44.w,
                            width: 360.w,
                            child: _buildTabbarMenu(),
                          )),
                    )
                  ];
                },
                body: _buildTabbarPage(),
              ));
        });
  }

  _buildTabbarPage() {
    return SafeArea(
      top: false,
      child: Obx(() {
        return controller.user.value.userId == controller.userId
            ? TabBarView(controller: controller.tabController, children: [
                UserListVideoPage(userId: controller.userId),
                UserListDynamicPage(userId: controller.userId),
              ])
            : const SizedBox.shrink();
      }),
    );
  }

  _buildTabbarMenu() {
    return Obx(() {
      return controller.user.value.userId == controller.userId
          ? TabBar(
              controller: controller.tabController,
              labelColor: COLOR.white,
              tabAlignment: TabAlignment.start,
              unselectedLabelColor: COLOR.white.withValues(alpha: 0.6),
              labelStyle:
                  TextStyle(fontSize: 16.w, fontWeight: FontWeight.bold),
              unselectedLabelStyle:
                  TextStyle(fontSize: 16.w, fontWeight: FontWeight.normal),
              dividerHeight: 0,
              isScrollable: true,
              labelPadding: EdgeInsets.only(left: 14.w, right: 10.w),
              indicator: EasyFixedIndicator(
                color: COLOR.color_FACC00,
                width: 17.w,
                height: 2.w,
              ),
              indicatorPadding: EdgeInsets.only(bottom: 9.w),
              tabs: [
                Tab(text: '视频${controller.user.value.workNum}'),
                Tab(text: '动态${controller.user.value.dynamicNum}'),
              ],
            )
          : const SizedBox.shrink();
    });
  }

  _buildUserPageHeaderView() {
    return Obx(() {
      return controller.user.value.userId == controller.userId
          ? Container(
              height: 70.w,
              width: 360.w,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(35.w),
                    child: ImageView(
                      src: controller.user.value.logo!,
                      width: 70.w,
                      height: 70.w,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.circular(35.w),
                      defaultPlace: AppImagePath.app_default_placeholder_v,
                    ),
                  ),
                  10.horizontalSpace,
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                        Text(
                          controller.user.value.nickName!,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold),
                        ),
                        TextView(
                            text: '用户ID：${controller.user.value.userId}',
                            fontSize: 13.w,
                            color: Colors.white.withValues(alpha: 0.8))
                      ])),
                  10.horizontalSpace,
                  Container(
                    width: 66.w,
                    height: 28.w,
                    decoration: BoxDecoration(
                      color: controller.user.value.attentionHe == true
                          ? COLOR.white.withValues(alpha: 0.1)
                          : COLOR.color_f50d4b,
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: Center(
                      child: TextView(
                          text: controller.user.value.attentionHe == true
                              ? '已关注'
                              : '关注',
                          color: controller.user.value.attentionHe == true
                              ? Colors.white
                              : COLOR.white_80,
                          fontSize: 13.w,
                          fontWeight: FontWeight.w500),
                    ),
                  ).onOpaqueTap(() {
                    controller.onClick("关注");
                  }),
                ],
              ),
            )
          : const SizedBox.shrink();
    });
  }

  _buildUserInfoView() {
    return Obx(() {
      return controller.user.value.userId == controller.userId
          ? Container(
              height: 120.w,
              decoration: BoxDecoration(
                color: COLOR.color_161824,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(14.w),
                  topRight: Radius.circular(14.w),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.w),
                  // 获赞数 粉丝
                  _buildUserPageFansView(controller.user.value),
                  SizedBox(height: 14.w),
                  Container(
                    width: 360.w - 28.w,
                    height: 44.w,
                    decoration: BoxDecoration(
                        color: COLOR.white_10,
                        borderRadius: BorderRadius.circular(2.r)),
                    margin: EdgeInsets.symmetric(horizontal: 14.w),
                    child: Row(
                      children: [
                        TextView(
                                text: '作品评分',
                                fontSize: 14.w,
                                color: COLOR.white)
                            .marginLeft(10.w),
                        SimpleStarRating(
                          starCount: 5,
                          rating: controller.workScore.value.toDouble(),
                          size: 18.w,
                          allowHalfRating: false,
                          filledIcon: ImageView(
                            src: AppImagePath.mine_user_start_select,
                            width: 18.w,
                            height: 18.w,
                          ),
                          nonFilledIcon: ImageView(
                            src: AppImagePath.mine_user_start_unselect,
                            width: 18.w,
                            height: 18.w,
                          ),
                          spacing: 8.w,
                          isReadOnly: controller.user.value.scoreFlag ?? false,
                          onRated: (rating) {
                            controller.workScore.value = rating?.toInt() ?? 0;
                          },
                        ).marginLeft(10.w),
                        Obx(() {
                          return TextView(
                              text: '${controller.workScore.value}分',
                              fontSize: 14.w,
                              color: COLOR.color_FACC00);
                        }).marginLeft(8.w),
                        const Spacer(),
                        Visibility(
                            visible:
                                !(controller.user.value.scoreFlag ?? false),
                            child: Container(
                              height: 28.w,
                              width: 50.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: COLOR.color_f50d4b,
                                borderRadius: BorderRadius.circular(2.w),
                              ),
                              child: TextView(
                                text: '确定',
                                fontSize: 13.w,
                                color: COLOR.white,
                              ),
                            ).onTap(() {
                              controller.scoreUser();
                            })).marginRight(10.w)
                      ],
                    ),
                  ),
                  SizedBox(height: 10.w),
                ],
              ),
            )
          : SizedBox(
              width: 360.w,
              height: 109.w,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
    });
  }

  // 粉丝 关注
  Widget _buildUserPageFansView(UserInfo user) {
    return Container(
      padding: EdgeInsets.only(left: 14.w, right: 14.w),
      height: 25.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fansCountView(Utils.numFmtCh(user.likeNum ?? 0), '获赞'),
          20.horizontalSpace,
          _fansCountView('${user.ua}', '关注'),
          20.horizontalSpace,
          _fansCountView('${user.worksScore}', '评分',
              valueColor: COLOR.color_FACC00),
        ],
      ),
    );
  }

  Widget _fansCountView(String count, String title,
      {GestureTapCallback? onTap, Color valueColor = Colors.white}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            count,
            style: TextStyle(
                color: valueColor, fontSize: 18.w, fontWeight: FontWeight.w700),
          ).marginOnly(right: 2.w),
          Text(
            title,
            style: TextStyle(
                color: COLOR.white.withValues(alpha: 0.5),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          )
        ],
      ),
    );
  }
}
