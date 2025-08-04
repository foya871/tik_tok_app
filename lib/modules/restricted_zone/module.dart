import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/restricted_zone_mask/restricted_zone_mask.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/video_classify_model/video_classify_model.dart';
import 'package:tik_tok_app/modules/video_list_by_classify/module.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';

import 'controller.dart';

class RestrictedZoneModule extends GetView<RestrictedZoneController> {
  const RestrictedZoneModule({super.key, this.isProhibit = true});

  final bool isProhibit;

  @override
  String? get tag => isProhibit ? 'isProhibit_true' : 'isProhibit_false';

  Widget _buildVideoClassifyTabBar() {
    return Obx(() => TabBar(
          indicatorColor: Colors.white,
          unselectedLabelStyle: TextStyle(
            fontSize: 17.w,
            color: Colors.white.withValues(alpha: 0.5),
          ),
          labelStyle: TextStyle(
            fontSize: 17.w,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          isScrollable: true,
          indicator: BoxDecoration(
            color: const Color(0xfff50b4c),
            borderRadius: BorderRadius.circular(4.w),
          ),
          indicatorPadding:
              EdgeInsets.only(left: 10.w, right: 10.w, bottom: 0, top: 44),
          dividerHeight: 0,
          tabAlignment: TabAlignment.start,
          tabs: controller.classifys
              .map((e) => Tab(
                    text: e.classifyTitle ?? '????',
                  ))
              .toList(),
        ));
  }

  PreferredSizeWidget _buildScaffoldAppBar() {
    return AppBar(
        // pinned: true, // 是否固定顶部
        // floating: true, // 是否允许悬浮
        // elevation: 1,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.w),
          child: Container(
            height: 1.w,
            width: double.infinity,
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
        title: Row(
          spacing: 10.w,
          children: [
            Expanded(
                child: GestureDetector(
              onTap: () {
                Get.toNamed(Routes.search);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 9.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4.w),
                ),
                child: Text(
                  "请输入你想要搜索的关键字",
                  style: TextStyle(
                    fontSize: 13.w,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.41.w,
                  ),
                ),
              ),
            )),
            isProhibit
                ? GestureDetector(
                    onTap: () {
                      Get.toVip(
                        fromPosition:
                            Jump2VipPageReportFromPositionTypeEnum.forbidden,
                      );
                    },
                    child: Image.asset(
                      AppImagePath.icons_jump_vip_v_icon,
                      width: 30.w,
                    ),
                  )
                : Row(
                    spacing: 12.w,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.toAiHome();
                        },
                        child: Image.asset(
                          AppImagePath.icons_ic_ai,
                          width: 34.w,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(Routes.signIn);
                        },
                        child: Image.asset(
                          AppImagePath.icons_ic_sign,
                          width: 34.w,
                        ),
                      ),
                    ],
                  ),
          ],
        ));
  }

  Widget _buildNestedScrollViewBody(List<VideoClassifyModel> classifys) {
    return TabBarView(
      children:
          classifys.map((e) => VideoListByClassifyModule(classify: e)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return controller.canWatch
        ? SafeArea(
            child: Scaffold(
              appBar: _buildScaffoldAppBar(),
              body: Obx(() => DefaultTabController(
                    length: controller.classifys.length,
                    child: NestedScrollView(
                      headerSliverBuilder: (context, innerBoxScrolled) {
                        return [
                          SliverAppBar(
                            pinned: false, // 是否固定顶部
                            floating: false, // 是否允许悬浮
                            title: _buildVideoClassifyTabBar(),
                            leadingWidth: 0,
                            titleSpacing: 0,
                            actions: const [],
                          )
                        ];
                      },
                      body: _buildNestedScrollViewBody(controller.classifys)
                          .keepAlive,
                    ),
                  )),
            ),
          )
        : const RestrictedZoneMask();
  }
}
