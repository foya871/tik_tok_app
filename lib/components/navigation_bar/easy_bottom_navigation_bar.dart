/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-10 19:22:33
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-02-26 09:37:05
 * @FilePath: /tik_tok_app/lib/components/navigation_bar/easy_bottom_navigation_bar.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';

class EasyBottomNavigationBar extends BottomNavigationBar {
  EasyBottomNavigationBar.common({
    super.key,
    required super.items,
    required super.currentIndex,
    required super.onTap,
    bool showLabels = true,
  }) : super(
          showSelectedLabels: showLabels,
          showUnselectedLabels: showLabels,
          elevation: 0,
          backgroundColor: Styles.color.blackBg,
          unselectedItemColor: const Color(0xff999999),
          selectedItemColor: const Color(0xffffffff),
          selectedLabelStyle: TextStyle(
              fontSize: 12.w, fontWeight: FontWeight.w500, color: Colors.white),
          unselectedLabelStyle: TextStyle(
              fontSize: 12.w,
              fontWeight: FontWeight.w500,
              color: const Color(0xff999999)),
          type: BottomNavigationBarType.fixed,
        );
}
