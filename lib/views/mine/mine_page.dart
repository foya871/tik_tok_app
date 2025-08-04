import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/components/user_type/UserUntil.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tuple/tuple.dart';

import '../../generate/app_image_path.dart';
import '../../model/user/user_info_model.dart';
import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      body: CustomScrollView(
        slivers: [
          _buildAppber(),
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: COLOR.color_161824,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.w),
                  topRight: Radius.circular(10.w),
                ),
              ),
              height: 120.w,
              child: Column(
                children: [
                  10.verticalSpace,
                  buildFansView(
                    controller.userService.user,
                    callback: controller.onClick,
                  ),
                  14.verticalSpace,
                  buildMemberView(controller.userService.user),
                ],
              ),
            ).marginBottom(3.w),
          ),
          SliverList.builder(
              itemCount: controller.functionList.length,
              itemBuilder: (context, index) {
                return GetBuilder<MinePageController>(builder: (_) {
                  return _buildFunctionCell(
                    controller.functionList[index],
                    onTap: controller.onClick,
                  );
                });
              }),
          SliverToBoxAdapter(
            child: SizedBox(height: 30.w),
          ),
        ],
      ),
    );
  }

  Widget _buildFunctionCell(Tuple3<String, String, String> model,
      {required Function(String) onTap}) {
    return Container(
      height: 47.w,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ImageView(
            src: model.item1,
            width: 21.w,
            height: 21.w,
          ),
          11.horizontalSpace,
          Expanded(
            child: TextView(
              text: model.item2,
              fontSize: 15.w,
              color: COLOR.white,
            ),
          ),
          if (model.item2 == '签到福利')
            Container(
              width: 5.w,
              height: 5.w,
              decoration: BoxDecoration(
                color: COLOR.color_f50d4b,
                borderRadius: BorderRadius.circular(2.5.w),
              ),
            ).marginRight(6.w),
          if (model.item3.isNotEmpty)
            TextView(
              text: model.item3,
              color: COLOR.white.withValues(alpha: 0.6),
              fontSize: 14.w,
            ).marginRight(10.w),
          ImageView(
            src: AppImagePath.mine_cell_arrow,
            width: 5.w,
            height: 9.w,
          )
        ],
      ),
    ).onOpaqueTap(() => onTap(model.item2));
  }

  Widget _buildAppber() {
    return SliverAppBar(
      backgroundColor: COLOR.color_161616,
      elevation: 0,
      pinned: true,
      expandedHeight: kToolbarHeight + 106.w - 10.w,
      flexibleSpace: FlexibleSpaceBar(
        background: Obx(() => Stack(
              children: [
                Positioned.fill(
                  child: Obx(() => ImageView(
                        src: controller.userService.user.bgImg?.isNotEmpty ==
                                true
                            ? controller.userService.user.bgImg!
                            : AppImagePath.mine_top_bg,
                      )),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _buildUserAvatarInfo(),
                ),
              ],
            )),
      ),
      actions: [
        IconButton(
          onPressed: () => controller.onClick('分享推广'),
          icon: ImageView(
            src: AppImagePath.mine_qrcode,
            width: 24.w,
            height: 24.w,
          ),
        ),
        Stack(
          children: [
            IconButton(
              onPressed: () => controller.onClick('消息中心'),
              icon: ImageView(
                src: AppImagePath.mine_message,
                width: 24.w,
                height: 24.w,
              ),
            ),
            Obx(() {
              return controller.userService.user.noticeNotReadNum! > 0
                  ? Positioned(
                      right: 8.w,
                      top: 8.w,
                      child: Container(
                        width: 8.w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_ff004e,
                          borderRadius: BorderRadius.circular(4.w),
                        ),
                      ),
                    )
                  : const SizedBox.shrink();
            })
          ],
        ),
        IconButton(
          onPressed: () => controller.onClick('设置'),
          icon: ImageView(
            src: AppImagePath.mine_setting,
            width: 24.w,
            height: 24.w,
          ),
        ),
        SizedBox(width: 7.w),
      ],
    );
  }

  Widget _buildUserAvatarInfo() {
    return Container(
      height: 90.w,
      padding: EdgeInsets.only(left: 14.w, right: 14.w, bottom: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(37.w),
            child: Container(
              color: Colors.white,
              width: 74.w,
              height: 74.w,
              child: Obx(() => Center(
                    child: GestureDetector(
                      onTap: () => controller.onClick("编辑资料"),
                      child: ImageView(
                        src: "${controller.userService.user.logo}",
                        width: 70.w,
                        height: 70.w,
                        fit: BoxFit.cover,
                        borderRadius: BorderRadius.circular(35.w),
                        defaultPlace: AppImagePath.app_default_placeholder_v,
                      ),
                    ),
                  )),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextView(
                      text: controller.userService.user.nickName ?? '吃瓜群众',
                      fontSize: 18.w,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    4.horizontalSpace,
                    ImageView(
                      src: UserUtils.queryUserUpLeveImg(
                          controller.userService.user.level ?? 0),
                      width: 24.w,
                      height: 13.w,
                    ),
                  ],
                ),
                4.verticalSpace,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 24,
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      decoration: BoxDecoration(
                        color: COLOR.color_D8D8D8.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(2.w),
                      ),
                      child: Center(
                        child: TextView(
                          text: 'ID:${controller.userService.user.userId}',
                        ),
                      ),
                    ).marginRight(6.w),
                    if (controller.userService.user.cityName?.isNotEmpty ==
                        true)
                      Container(
                        height: 24,
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        decoration: BoxDecoration(
                          color: COLOR.color_D8D8D8.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        child: Center(
                          child: TextView(
                            text: controller.userService.user.cityName!,
                          ),
                        ),
                      ),
                  ],
                )
              ],
            ),
          ),
          4.horizontalSpace,
          ImageView(
            src: AppImagePath.mine_head_arrow,
            width: 20.w,
            height: 20.w,
          ).onOpaqueTap(() => controller.onClick('编辑资料')),
        ],
      ),
    ).onOpaqueTap(() => controller.onClick('编辑资料'));
  }

  Widget buildFansView(UserInfo user, {required Function(String) callback}) {
    return Obx(() {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        height: 25.w,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            fansCountView(
                Utils.numFmt(controller.userService.user.getLike ?? 0), '获赞',
                onTap: () => callback('获赞')),
            20.horizontalSpace,
            fansCountView('${controller.userService.user.commentNum}', '评价',
                onTap: () => callback('评价')),
            20.horizontalSpace,
            fansCountView('${controller.userService.user.ua}', '关注',
                onTap: () => callback('关注')),
            20.horizontalSpace,
            fansCountView('${controller.userService.user.bu}', '粉丝',
                onTap: () => callback('粉丝')),
          ],
        ),
      );
    });
  }

  Widget fansCountView(String count, String title,
      {GestureTapCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Text(
            count,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.w,
              fontWeight: FontWeight.w600,
            ),
          ).marginOnly(right: 2.w),
          Text(
            title,
            style: TextStyle(
              color: COLOR.white.withValues(alpha: 0.5),
              fontSize: 14.w,
              fontWeight: FontWeight.w600,
            ),
          )
        ],
      ),
    );
  }

  Widget buildMemberView(UserInfo user) {
    return Container(
      height: 64.w,
      width: 360.w,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 163.w,
            height: 64.w,
            child: Stack(
              children: [
                Positioned(
                  child: ImageView(
                    src: AppImagePath.mine_function_vip,
                    fit: BoxFit.cover,
                    width: 163.w,
                    height: 64.w,
                  ),
                ),
                Positioned(
                  top: 34.w,
                  left: 64.w,
                  child: Obx(() {
                    return TextView(
                      text: controller.userService.user.vipStatus! > 0
                          ? '${Utils.dateFmt(controller.userService.user.expiredVip!)}到期'
                          : '开通会员 >',
                      color: COLOR.color_ffe2b7,
                      fontSize: 12.w,
                    );
                  }),
                ),
              ],
            ),
          ).onOpaqueTap(() => controller.onClick('会员中心')),
          SizedBox(
            width: 163.w,
            height: 64.w,
            child: Stack(
              children: [
                Positioned(
                  child: ImageView(
                    src: AppImagePath.mine_function_gold,
                    fit: BoxFit.cover,
                    width: 163.w,
                    height: 64.w,
                  ),
                ),
                Positioned(
                  top: 34.w,
                  left: 58.w,
                  child: Obx(() {
                    return TextView(
                      text: '剩余${controller.userService.assets.gold}金币',
                      color: COLOR.color_ffe2b7,
                      fontSize: 12.w,
                    );
                  }),
                ),
              ],
            ),
          ).onOpaqueTap(() => controller.onClick('金币充值'))
        ],
      ),
    );
  }

  Widget _buildMemberCard({
    required String image,
    required String text,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 163.w,
      height: 64.w,
      child: Stack(
        children: [
          Positioned(
            child: ImageView(
              src: image,
              fit: BoxFit.cover,
              width: 163.w,
              height: 64.w,
            ),
          ),
          Positioned(
            top: 34.w,
            left: 63.w,
            child: TextView(
              text: text,
              color: COLOR.color_ffe2b7,
              fontSize: 12.w,
            ),
          ),
        ],
      ),
    ).onOpaqueTap(onTap);
  }
}
