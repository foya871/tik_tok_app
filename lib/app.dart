/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-03-22 15:08:13
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @Description: 
 * @FilePath: /tik_tok_app/lib/app.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/routes/pages.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/logger.dart';
import 'package:tik_tok_app/views/main/main_controller.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const entranceRoute = Routes.launch;
    const defaultTextStyle = TextStyle(color: COLOR.primaryText);
    return ScreenUtilInit(
      // 750 1334
      designSize: const Size(360, 690),
      child: GetMaterialApp(
        theme: ThemeData(
          primaryColor: Colors.black,
          // scaffoldBackgroundColor: COLOR.scaffoldBg,
          scaffoldBackgroundColor: const Color(0xff161824),
          textTheme: const TextTheme(
            displayLarge: defaultTextStyle,
            displayMedium: defaultTextStyle,
            displaySmall: defaultTextStyle,
            headlineLarge: defaultTextStyle,
            headlineMedium: defaultTextStyle,
            headlineSmall: defaultTextStyle,
            titleLarge: defaultTextStyle,
            titleMedium: defaultTextStyle,
            titleSmall: defaultTextStyle,
            bodyLarge: defaultTextStyle,
            bodyMedium: defaultTextStyle,
            bodySmall: defaultTextStyle,
            labelLarge: defaultTextStyle,
            labelMedium: defaultTextStyle,
            labelSmall: defaultTextStyle,
          ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            scrolledUnderElevation: 0.0,
            // backgroundColor: COLOR.scaffoldBg,
            backgroundColor: const Color(0xff161824),
            titleTextStyle: const TextStyle(
              fontSize: 18,
              color: COLOR.white,
              fontWeight: FontWeight.w500,
            ),
            elevation: 0,
            iconTheme: const IconThemeData(color: COLOR.white),
            surfaceTintColor: COLOR.hexColor('#ffffff'),
            actionsIconTheme:
                IconThemeData(color: Styles.color.appBarIconColor),
            toolbarTextStyle: TextStyle(color: Styles.color.primaryText),
          ),
          sliderTheme: const SliderThemeData(
            trackHeight: 6,
            disabledActiveTrackColor: COLOR.color_393939,
            disabledInactiveTrackColor: COLOR.color_393939,
            disabledThumbColor: COLOR.white,
            thumbColor: COLOR.white,
            disabledSecondaryActiveTrackColor: COLOR.color_393939,
            inactiveTrackColor: COLOR.color_393939,
            activeTickMarkColor: COLOR.color_B93FFF,
            activeTrackColor: COLOR.color_B93FFF,
          ),
        ),
        initialRoute: entranceRoute,
        getPages: Pages.pages,
        navigatorObservers: [CustomNavigatorObserver()],
        builder: (context, child) {
          return FlutterSmartDialog(child: child);
        },
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  @override
  void didPop(Route route, Route? previousRoute) {
    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }

    final index = mainvc?.currentIndexName.value;
    if (index == MainTabName.mine &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith(Routes.main)) {
      Get.find<UserService>().updateAll();
    }
    super.didPop(route, previousRoute);
  }
}
