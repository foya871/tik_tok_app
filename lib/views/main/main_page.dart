import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';

import '../../assets/styles.dart';
import '../../components/easy_button.dart';
import '../../components/image_view.dart';
import '../../components/navigation_bar/easy_bottom_navigation_bar.dart';
import '../../components/safe_state.dart';
import '../../generate/app_image_path.dart';
import '../../model/activity/activity_model.dart';
import '../../modules/restricted_zone/module.dart';
import '../../modules/welfare_station/module.dart';
import '../../services/storage_service.dart';
import '../../utils/ad_jump.dart';
import '../../utils/color.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../../utils/init_ad_vertisement_info.dart';
import '../community/community_page.dart';
import '../douyin/dou_yin_page/dou_yin_page.dart';
import '../douyin/main_drawer/main_drawer_view.dart';
import '../mine/mine_page.dart';
import 'main_controller.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends SafeState<MainPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _rotationController;
  // MinePageController logic = Get.put(MinePageController());

  StorageService get storageService => Get.find<StorageService>();
  bool get isShiPinFirst => storageService.shortSettingAsHome;

  (String, String, String, Widget) get fuLi => const (
        '福利',
        AppImagePath.tabbar_t1,
        AppImagePath.tabbar_t1_y,
        WelfareStationModule()
      );

  (String, String, String, Widget) get douYin => (
        '抖阴',
        AppImagePath.tabbar_t2,
        AppImagePath.tabbar_t2_y,
        const DouYinPage(isProhibit: false),
      );

  (String, String, String, Widget) get youXuan => (
        '优选',
        AppImagePath.tabbar_t3,
        AppImagePath.tabbar_t3_y,
        const RestrictedZoneModule(isProhibit: false),
      );

  (String, String, String, Widget) get faXian => (
        '发现',
        AppImagePath.tabbar_t4,
        AppImagePath.tabbar_t4_y,
        const CommunityPage(),
      );

  (String, String, String, Widget) get jinQu => (
        '禁区',
        AppImagePath.tabbar_t5,
        AppImagePath.tabbar_t5_y,
        const RestrictedZoneModule(),
      );

  (String, String, String, Widget) get mine => (
        '我的',
        AppImagePath.tabbar_t6,
        AppImagePath.tabbar_t6_y,
        const MinePage(),
      );

  List<(String, String, String, Widget)> _getViewPages(
          MainController mainController) =>
      mainController.tabs.map(_getViewPage).toList();

  (String, String, String, Widget) _getViewPage(MainTabName name) =>
      switch (name) {
        MainTabName.welfareStation => fuLi,
        MainTabName.douYin => douYin,
        MainTabName.preferred => youXuan,
        MainTabName.community => faXian,
        MainTabName.restrictedZone => jinQu,
        MainTabName.mine => mine,
      };

  List<(String, String, String, Widget)> get _viewPages => [
        ...(isShiPinFirst ? [douYin, fuLi] : [fuLi, douYin]),
        youXuan,
        faXian,
        jinQu,
        mine,
      ];

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(); // 让动画持续重复
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  BottomNavigationBarItem _buildBarItem({
    required String label,
    required String icon,
    required String activeIcon,
  }) {
    return BottomNavigationBarItem(
      label: label,
      icon: Image.asset(icon, width: 26.w, height: 26.w),
      activeIcon: Image.asset(activeIcon, width: 26.w, height: 26.w),
    );
  }

  ///右边广告
  Widget _buildFixedAd() {
    final localStore = Get.find<StorageService>();
    ActivityModel? fixedAd = localStore.fixedAd;
    if (fixedAd == null) return const SizedBox.shrink();
    ValueNotifier<bool> showRightAd = ValueNotifier(true);
    return ValueListenableBuilder(
        valueListenable: showRightAd,
        builder: (context, value, child) {
          if (!value) return const SizedBox.shrink();
          return SizedBox(
            width: 89.w,
            height: 89.w,
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                ImageView(
                        src: fixedAd.coverPicture ?? '',
                        width: 80.w,
                        height: 80.w)
                    .onTap(() =>
                        kAdjump(fixedAd.actUrl ?? '', fixedAd.actId ?? 0, 2)),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Image.asset(
                    AppImagePath.icons_ic_cancel,
                    width: 18.w,
                    height: 18.w,
                  ).onTap(() => showRightAd.value = false),
                )
              ],
            ),
          ).paddingBottom(60.w);
        });
  }

  Widget _buildBottomTab() {
    final homeContoller = Get.find<MainController>();
    return ValueListenableBuilder(
      valueListenable:
          storageService.listenable([StorageKey.shortSettingAsHome]),
      builder: (context, value, child) => Obx(() {
        final viewPages = _getViewPages(homeContoller);
        final currentIndex = homeContoller.currentTabIndex;
        return EasyBottomNavigationBar.common(
          currentIndex: currentIndex,
          onTap: homeContoller.changeMainTabIndex,
          items: viewPages
              .map(
                (e) => _buildBarItem(label: e.$1, icon: e.$2, activeIcon: e.$3),
              )
              .toList(),
        );
      }),
    );
  }

  Widget _buildBottomAd() {
    final bottomAd =
        initWeightAdvertisementInfo(AdPlaceNameEnum.BOTTOM_BANNER_APP);
    ValueNotifier<bool> showAd = ValueNotifier(true);
    return ValueListenableBuilder(
        valueListenable: showAd,
        builder: (context, value, child) {
          return Positioned(
            left: 12.w,
            right: 12.w,
            bottom: 3.w,
            height: 49.w,
            child: Visibility(
              visible: value && bottomAd != null,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    bottom: 0,
                    right: 5.w,
                    child: Container(
                      height: 40.w,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(4.w)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          5.w.horizontalSpace,
                          ImageView(
                            src: bottomAd?.adImage ?? '',
                            borderRadius: BorderRadius.circular(5.w),
                            width: 36.w,
                            height: 36.w,
                          ),
                          8.w.horizontalSpace,
                          Expanded(
                            child: Text(
                              bottomAd?.adName ?? '',
                              style: kTextStyle(Colors.white, fontsize: 14.w),
                              maxLines: 1,
                            ),
                          ),
                          3.horizontalSpace,
                          EasyButton.child(
                              Text('领取',
                                  style:
                                      kTextStyle(Colors.black, fontsize: 12.w)),
                              width: 48.w,
                              height: 26.w,
                              backgroundColor: COLOR.playerThemColor,
                              borderRadius: BorderRadius.circular(10.w)),
                          5.horizontalSpace,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Image.asset(
                      AppImagePath.icons_ic_cancel,
                      width: 18.w,
                      height: 18.w,
                    ).onTap(() => showAd.value = false),
                  )
                ],
              ).onTap(() => kAdjump(bottomAd, bottomAd?.adId ?? 0)),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    final homeContoller = Get.find<MainController>();
    return SafeArea(
      top: false,
      bottom: kIsWeb ? true : false,
      child: Scaffold(
        key: homeContoller.scaffoldKey,
        floatingActionButton: _buildFixedAd(),
        // floatingActionButton: Obx(
        //   () => homeContoller.currentIndex.value == 1
        //       ? GestureDetector(
        //           onTap: () => Get.toNamed(Routes.douYin),
        //           child: Container(
        //             width: 50.w,
        //             height: 50.w,
        //             alignment: Alignment.topCenter,
        //             decoration: BoxDecoration(
        //               borderRadius: BorderRadius.circular(12.5.w),
        //             ),
        //             child: AnimatedBuilder(
        //               animation: _rotationController,
        //               builder: (_, child) => Transform.rotate(
        //                 angle: _rotationController.value * 2 * pi,
        //                 alignment: Alignment.center,
        //                 child: child,
        //               ),
        //               child: Image.asset(
        //                 // "assets/images/ic_jump_2_short_video.png",
        //                 AppImagePath.shi_pin_ic_jump_2_short_video,
        //                 width: 50.w,
        //                 height: 50.w,
        //               ),
        //             ),
        //           ),
        //         )
        //       : _buildFixedAd(),
        // ),
        // floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        // floatingActionButtonLocation:
        //     CustomFabLocation(dx: 375.w - 50.w, dy: 180.h),
        drawer: _drawer(context),

        body: Stack(children: [
          Positioned.fill(
            child: Obx(
              () => LazyLoadIndexedStack(
                index: homeContoller.currentTabIndex,
                preloadIndexes: const [0],
                children: _viewPages.map((e) => e.$4).toList(),
              ),
            ),
          ),
          _buildBottomAd(),
        ]),
        bottomNavigationBar: kIsWeb
            ? Container(
                color: Colors.black,
                padding: const EdgeInsets.only(bottom: 20),
                child: _buildBottomTab())
            : _buildBottomTab(),
      ),
    );
  }

  Widget _drawer(BuildContext context) {
    return Row(
      children: [
        MainDrawerPage(),
        Expanded(
          child: Container(
            color: COLOR.black.withValues(alpha: 0.1),
          ).onOpaqueTap(() => Navigator.pop(context)),
        )
      ],
    );
  }
}
