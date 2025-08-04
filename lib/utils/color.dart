// ignore_for_file: constant_identifier_names, non_constant_identifier_names

/*
 * @Author: wangdazhuang
 * @Date: 2024-07-16 14:09:53
 * @LastEditTime: 2025-03-24 11:06:50
 * @LastEditors: chentuan guotengda7204@gmail.com

 * @Description: 
 * @FilePath: /tik_tok_app/lib/utils/color.dart
 */
import 'dart:math';
import 'package:flutter/material.dart';

class COLOR {
  COLOR._();

  /// 4位 COLOR.hexColor("#999")
  /// 7位 COLOR.hexCOlor('#2e233e')
  static Color hexColor(String hexString) {
    final buffer = StringBuffer();
    //#fff
    bool isFour = hexString.length == 4;
    if (hexString.length == 6 || hexString.length == 7 || isFour) {
      buffer.write('ff');
    }
    buffer.write(hexString.replaceFirst('#', ''));
    if (isFour) {
      buffer.write(hexString.substring(1));
    }
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  ///随机颜色
  static Color randomColor() {
    return Color.fromRGBO(Random().nextInt(256), Random().nextInt(256),
        Random().nextInt(256), 1.0);
  }

  static const playerThemColor = white;
  static const themColor = color_161616;
  static const primaryText = Colors.white;
  static const backButton = Colors.white;
  static const scaffoldBg = color_161616;
  static const loading = color_ff3c4d;
  static const aiPrimary = color_ff004e;
  static const divider = color_EEEEEE;

  static const white = Colors.white;
  static const black = Colors.black;
  static const transparent = Colors.transparent;
  static const color_D8201D = Color(0xffD8201D);
  static const color_333333 = Color(0xff333333);
  static const color_666666 = Color(0xff666666);
  static const color_999999 = Color(0xff999999);
  static const color_F5F5F5 = Color(0xffF5F5F5);
  static const color_DD001B = Color(0xffDD001B);
  static const color_F0F0F0 = Color(0xffF0F0F0);
  static const color_48382C = Color(0xff48382C);
  static const color_FAF5DF = Color(0xffFAF5DF);
  static const color_F52443 = Color(0xffF52443);
  static const color_D7D8D9 = Color(0xffD7D8D9);
  static const color_FFE5E5 = Color(0xffFFE5E5);
  static const color_FF4340 = Color(0xffFF4340);
  static const color_A4A4B2 = Color(0xffA4A4B2);
  static const color_EFEFEF = Color(0xffEFEFEF);
  static const color_FFDAD9 = Color(0xffFFDAD9);
  static const color_FF0000 = Color(0xffFF0000);
  static const color_FFB5B5 = Color(0xffFFB5B5);
  static const color_D5D5D5 = Color(0xffD5D5D5);
  static const color_DC143C = Color(0xffDC143C);
  static const color_F40302 = Color(0xffF40302);
  static const color_4490F8 = Color(0xff4490F8);
  static const color_F3F4F5 = Color(0xffF3F4F5);
  static const color_1D1D1D = Color(0xff1D1D1D);
  static const color_111 = Color(0xff111111);
  static const color_423765 = Color(0xff423765);

  static const color_898A8E = Color(0xff898A8E);
  static const color_B940FF = Color(0xffB940FF);
  static const color_B93FFF = Color(0xffB93FFF);
  static const color_9B9B9B = Color(0xff9B9B9B);
  static const color_E5E5E5 = Color(0xffE5E5E5);
  static const color_F6C246 = Color(0xffF6C246);
  static const color_B5B5B5 = Color(0xffB5B5B5);
  static const color_FABD95 = Color(0xffFABD95);
  static const color_14151D = Color(0xff14151D);
  static const color_F0D94C = Color(0xffF0D94C);
  static const color_DDDDDD = Color(0xffDDDDDD);
  static const color_8D9198 = Color(0xff8D9198);
  static const color_DB3056 = Color(0xffDB3056);
  static const color_B65E04 = Color(0xffB65E04);
  static const color_BA226E = Color(0xffBA226E);
  static const color_FABC8A = Color(0xffFABC8A);
  static const color_EBEBEB = Color(0xffEBEBEB);
  static const color_8B8B98 = Color(0xff8B8B98);
  static const color_FFF1F2 = Color(0xffFFF1F2);
  static const color_F22F40 = Color(0xffF22F40);
  static const color_FEFEFE = Color(0xffFEFEFE);
  static const color_AFAFAF = Color(0xffAFAFAF);
  static const color_FE0303 = Color(0xffFE0303);
  static const color_AEAFB5 = Color(0xffAEAFB5);
  static const color_151515 = Color(0xff151515);
  static const color_808080 = Color(0xff808080);
  static const color_8F8F8F = Color(0xff8F8F8F);
  static const color_E9EFFC = Color(0xffE9EFFC);
  static const color_E7E7E7 = Color(0xffE7E7E7);
  static const color_2D2D2D = Color(0xff2D2D2D);
  static const color_313131 = Color(0xff313131);
  static const color_1F1F1F = Color(0xff1F1F1F);
  static const color_181818 = Color(0xff181818);
  static const color_CFCFCF = Color(0xffCFCFCF);
  static const color_2C2C2C = Color(0xff2C2C2C);
  static const color_FF5C5C = Color(0xffFF5C5C);
  static const color_393939 = Color(0xff393939);
  static const color_292A31 = Color(0xff292A31);
  static const color_2B2B2B = Color(0xff2B2B2B);
  static const color_959595 = Color(0xff959595);
  static const color_1B1B1B = Color(0xff1B1B1B);
  static const color_222222 = Color(0xff222222);
  static const color_9C9AA9 = Color(0xff9C9AA9);
  static const color_1E1E1E = Color(0xff1E1E1E);
  static const color_7FFCCD = Color(0xff7FFCCD);
  static const color_F2BF62 = Color(0xffF2BF62);
  static const color_292929 = Color(0xff292929);
  static const color_CD73FB = Color(0xffCD73FB);
  static const color_60262736 = Color(0x60262736);
  static const color_FEE041 = Color(0xffFEE041);
  static const color_EEEEEE = Color(0xffEEEEEE);
  static const color_FEF100 = Color(0xffFEF100);
  static const color_DBDBDB = Color(0xffDBDBDB);
  static const color_232323 = Color(0xff232323);
  static const color_B0B0B0 = Color(0xffB0B0B0);
  static const color_E77F36 = Color(0xffE77F36);
  static const color_343434 = Color(0xff343434);
  static const color_353535 = Color(0xff353535);
  static const color_F43670 = Color(0xffF43670);
  static const color_D2D2D2 = Color(0xffD2D2D2);
  static const color_E9E9E9 = Color(0xffE9E9E9);
  static const color_FF9000 = Color(0xffFF9000);
  static const color_FF9205 = Color(0xffFF9205);
  static const color_FF950C = Color(0xffFF950C);
  static const color_FAA100 = Color(0xffFAA100);
  static const color_212121 = Color(0xff212121);
  static const color_161616 = Color(0xff161616);
  static const color_161825 = Color(0xff161825);
  static const color_3B3B3B = Color(0xff3B3B3B);
  static const color_8d5527 = Color(0xff8d5527);
  static const color_A1A1A1 = Color(0xffA1A1A1);
  static const color_252525 = Color(0xff252525);
  static const color_F3C5A7 = Color(0xfff3c5a7);
  static const color_212326 = Color(0xff212326);
  static const color_ff3c4d = Color(0xffff3c4d);
  static const color_8e8e93 = Color(0xff8e8e93);
  static const color_3c9dff = Color(0xff3c9dff);
  static const color_4b2916 = Color(0xff4b2916);
  static const color_EDC788 = Color(0xffEDC788);
  static const color_918E91 = Color(0xff918E91);
  static const color_747474 = Color(0xff747474);
  static const color_C9C9C9 = Color(0xffC9C9C9);
  static const color_30EBF5 = Color(0xff30EBF5);
  static const color_9F9F9F = Color(0xff9F9F9F);
  static const color_A6323D = Color(0xffA6323D);
  static const color_8D8587 = Color(0xff8D8587);
  static const color_7389B2 = Color(0xFF7389B2);
  static const color_E89974 = Color(0xFFE89974);
  static const color_6AA6E7 = Color(0xFF6AA6E7);
  static const color_D4D1EB = Color(0xFFD4D1EB);
  static const color_FFC33C = Color(0xFFFFC33C);
  static const color_7B808E = Color(0xFF7B808E);
  static const color_cecece = Color(0xFFcecece);
  static const color_F2F2F2 = Color(0xFFF2F2F2);
  static const color_121212 = Color(0xFF121212);
  static const color_111316 = Color(0xFF111316);
  static const color_D3D3D3 = Color(0xFFD3D3D3);
  static const color_FFE585 = Color(0xFFFFE585);
  static const color_b7b7b7 = Color(0xFFb7b7b7);
  static const color_FF813E = Color(0xFFFF813E);
  static const color_090219 = Color(0xFF090219);
  static const color_FACC00 = Color(0xFFFACC00);
  static const color_ff004e = Color(0xFFff004e);
  static const color_acacb8 = Color(0xFFacacb8);
  static const white_80 = Color(0xCCFFFFFF);
  static const white_70 = Color(0xB3FFFFFF);
  static const white_60 = Color(0x99FFFFFF);
  static const white_50 = Color(0x80FFFFFF);
  static const white_30 = Color(0x4DFFFFFF);
  static const white_20 = Color(0x33FFFFFF);
  static const white_10 = Color(0x1AFFFFFF);
  static const color_FFB488 = Color(0xFFFFB488);
  static const color_BB602A = Color(0xFFBB602A);
  static const color_FFBE97 = Color(0xFFFFBE97);
  static const color_1A1A1A = Color(0xFF1A1A1A);
  static const color_fab672 = Color(0xFFfab672);
  static const black_70 = Color(0xB3000000);
  static const black_60 = Color(0x99000000);
  static const color_413a3a = Color(0xFF413a3a);
  static const color_ffa881 = Color(0xFFffa881);

  static const color_1b1634 = Color(0xFF1b1634);
  static const color_685f75 = Color(0xFF685f75);
  static const color_2f82ff = Color(0xFF2f82ff);
  static const color_b90038 = Color(0xFFb90038);
  static const color_282828 = Color(0xFF282828);
  static const color_00a2f9 = Color(0xFF00a2f9);
  static const color_FF00F0 = Color(0xFFFF00F0);
  static const color_19A2EE = Color(0xFF19A2EE);
  static const color_EC61B6 = Color(0xFFEC61B6);
  static const color_D7B078 = Color(0xFFD7B078);
  static const color_F8F8F8 = Color(0xFFF8F8F8);
  static const color_303030 = Color(0xFF303030);
  static const color_8C8C8C = Color(0xFF8C8C8C);
  static const color_D8D8D8 = Color(0xFFD8D8D8);
  static const color_CD944B = Color(0xFFCD944B);
  static const color_FFCC00 = Color(0xFFFFCC00);
  static const color_FFAC7A = Color(0xFFFFAC7A);
  static const color_004eff = Color(0xFF004eff);
  static const color_F8AC7E = Color(0xFFF8AC7E);
  static const color_161824 = Color(0xFF161824);
  static const color_ffe2b7 = Color(0xFFffe2b7);
  static const color_f50d4b = Color(0xFFf50d4b);
  static const color_f50b4c = Color(0xFFf50b4c);
  static const color_11121d = Color(0xFF11121d);
  static const color_232639 = Color(0xFF232639);
  static const color_19ffffff = Color(0x19ffffff);
  static const color_FA9D3B = Color(0xFFFA9D3B);
  static const color_00ACE1 = Color(0xFF00ACE1);
  static const color_00D3E5 = Color(0xFF00D3E5);

  // 不透明度50%
  static const Color translucent_46 = Color(0x75000000);
  static const Color translucent_50 = Color(0x80000000);

  static const Color color_323232 = Color(0xff323232);

  static const Color color_262626 = Color(0xff262626);
}

extension Alpha on Color {
  Color setAlpha(double alpha) {
    return withAlpha((alpha * 255).toInt());
  }
}
