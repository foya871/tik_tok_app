import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';

import '../../../components/image_view.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../event_bus/event_bus.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/query_model.dart';
import '../../../routes/routes.dart';
import '../../../services/storage_service.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../../main/main_controller.dart';
import '../focus_page/focus_page.dart';
import '../signin_page/signin_page.dart';
import 'dou_yin_list_page.dart';
import 'dou_yin_list_page_mode_container.dart';
import 'dou_yin_page_controller.dart';

class DouYinPage extends StatefulWidget {
  const DouYinPage({super.key, required this.isProhibit});

  final bool isProhibit;

  @override
  State<DouYinPage> createState() => _LongVideoModuleState();
}

class _LongVideoModuleState extends State<DouYinPage>
    with SingleTickerProviderStateMixin {
  final controller = Get.find<DouYinPageController>();

  final storage = Get.find<StorageService>();

  // int currentIndex = 0;
  RxBool isBlack = false.obs;
  String city = '';
  late QueryModel queryModel;

  @override
  void initState() {
    queryModel = storage.queryModel;
    super.initState();
  }

  Widget _buildSliverAppBarIsTabBar1() {
    return TabBar(
      controller: controller.tabController,
      onTap: (index) {
        storageService.setTabbarIndex(0);
        setState(() {
          isBlack.value = index == 4;
          controller.tabbarIndex.value = index;
          // currentIndex = index;
        });
      },
      tabs: _buildTabBar(),
      tabAlignment: TabAlignment.start,
      labelStyle: TextStyle(
        color: COLOR.white,
        fontSize: 17.sp,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
          color: controller.tabbarIndex.value == 4
              ? COLOR.white.withValues(alpha: 0.5)
              : COLOR.white.withValues(alpha: 0.75),
          fontSize: 17.w,
          fontWeight: FontWeight.w500),
      isScrollable: true,
      dividerHeight: 0,
      labelPadding: EdgeInsets.only(right: 12.w),
      indicator: EasyFixedIndicator(
        width: 26.w,
        height: 0.w,
        color: controller.tabbarIndex.value == 4 ? COLOR.black : COLOR.white,
      ),
    );
  }

  _buildTabBar() {
    List<Widget> items = [];

    for (int i = 0; i < controller.tabs.length; i++) {
      if (i == 0) {
        items.add(Row(
          children: [
            Tab(text: city.isEmpty ? "同城" : city),
            const SizedBox(
              width: 2,
            ),
            ImageView(
              src: AppImagePath.shi_pin_icon_down,
              width: 15.w,
              height: 15.w,
            )
          ],
        ).onOpaqueTap(() async {
          if (controller.tabbarIndex.value == 0) {
            var result = await Get.toNamed(Routes.selectCity);
            if (result != null) {
              city = result['cityName'];
              EventBusInst.fire(UpdateCityEvent(city));
            }
          } else {
            controller.tabController.animateTo(0);
            controller.tabbarIndex.value = 0;
          }
          setState(() {});
        }));
      } else {
        items.add(Tab(text: controller.tabs[i]));
      }
    }
    return items;
  }

  AppBar _buildAppBar({
    required bool showDrawer,
    required bool transparent,
  }) {
    return AppBar(
      backgroundColor: transparent ? COLOR.transparent : COLOR.color_161825,
      leading: !showDrawer
          ? null
          : SizedBox(
              width: 20.w,
              height: 20.w,
              child: Center(
                child: ImageView(
                    src: AppImagePath.shi_pin_icon_drawer,
                    width: 20.w,
                    height: 20.w),
              )).onOpaqueTap(() {
              final homeContoller = Get.find<MainController>();
              homeContoller.scaffoldKey.currentState?.openDrawer();
            }),
      title: _buildSliverAppBarIsTabBar1(),
      actions: [
        Image.asset(
          AppImagePath.icons_search,
          width: 20.w,
          height: 20.w,
        ).onTap(() {
          Get.toSearchPage();
        }),
        SizedBox(
          width: 14.w,
        ),
      ],
    );
  }

  Widget _buildBodyIsDefaultTabController() {
    return Stack(
      children: [
        Obx(() {
          return controller.tabbarIndex.value == 4
              ? Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    AppImagePath.shi_pin_signin_bg,
                    fit: BoxFit.fill,
                  ),
                )
              : const SizedBox.shrink();
        }),
        Obx(() {
          final tabIndex = controller.tabbarIndex.value;
          bool extendBodyBehindAppBar = false;
          bool showDawer = false;
          bool appbarTransparent = false;
          if (tabIndex == 2 || tabIndex == 3) {
            showDawer = true;
            if (controller.shortSettingListMode.isFalse) {
              extendBodyBehindAppBar = true;
              appbarTransparent = true;
            }
          } else if (tabIndex == 4) {
            appbarTransparent = true;
          }

          return Scaffold(
            backgroundColor: controller.tabbarIndex.value == 4
                ? COLOR.transparent
                : COLOR.color_161825,
            extendBodyBehindAppBar: extendBodyBehindAppBar,
            appBar: _buildAppBar(
              showDrawer: showDawer,
              transparent: appbarTransparent,
            ),
            body: TabBarView(
              controller: controller.tabController,
              children: [
                DouYinListPage.city(city).keepAlive,
                const FocusPage(),
                const DouYinListPageModeContainer.latest().keepAlive,
                const DouYinListPageModeContainer.hottest().keepAlive,
                const SigninPage(),
              ],
            ),
          );
        })
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DouYinPageController>(builder: (_) {
      return Container(
          color: controller.tabbarIndex.value == 4
              ? COLOR.color_EEEEEE
              : COLOR.color_161825,
          child: _buildBodyIsDefaultTabController());
    });
  }
}
