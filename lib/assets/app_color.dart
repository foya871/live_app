// ignore_for_file: constant_identifier_names, non_constant_identifier_names

/*
 * @Author: wangdazhuang
 * @Date: 2024-07-16 14:09:53
 * @LastEditTime: 2025-02-20 19:49:36
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/utils/app_color.dart
 */
import 'dart:math';
// import 'dart:ui';

import 'package:flutter/material.dart';

class AppColor {
  AppColor._();

  /// 4位 AppColor.hexColor("#999")
  /// 7位 AppColor.hexCOlor('#2e233e')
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

  static Color playerThemColor = color_27d4d0;
  static Color themColor = const Color(0xff121212);
  static const primaryText = color_333333;
  static const backButton = color_333333;
  static const scaffoldBg = color_FEFEFE;
  static const loading = color_27d4d0;

  static const white = Colors.white;
  static const black = Colors.black;
  static const transparent = Colors.transparent;
  static const color_333333 = Color(0xff333333);
  static const color_666666 = Color(0xff666666);
  static const color_999999 = Color(0xff999999);
  static const color_F5F5F5 = Color(0xffF5F5F5);
  static const color_F0F0F0 = Color(0xffF0F0F0);
  static const color_EFEFEF = Color(0xffEFEFEF);
  static const color_1D1D1D = Color(0xff1D1D1D);
  static const color_D5D5D5 = Color(0xffD5D5D5);
  static const color_EBEBEB = Color(0xffEBEBEB);
  static const color_808080 = Color(0xff808080);
  static const color_1B1B1B = Color(0xff1B1B1B);
  static const color_111111 = Color(0xff111111);
  static const color_222222 = Color(0xff222222);
  static const color_9B9B9B = Color(0xff9B9B9B);
  static const color_B5B5B5 = Color(0xffB5B5B5);
  static const color_E5E5E5 = Color(0xffE5E5E5);
  static const color_DDDDDD = Color(0xffDDDDDD);

  static const color_898A8E = Color(0xff898A8E);
  static const color_B940FF = Color(0xffB940FF);
  static const color_B93FFF = Color(0xffB93FFF);
  static const color_F6C246 = Color(0xffF6C246);
  static const color_FABD95 = Color(0xffFABD95);
  static const color_14151D = Color(0xff14151D);
  static const color_F0D94C = Color(0xffF0D94C);
  static const color_8D9198 = Color(0xff8D9198);
  static const color_DB3056 = Color(0xffDB3056);
  static const color_B65E04 = Color(0xffB65E04);
  static const color_BA226E = Color(0xffBA226E);
  static const color_FABC8A = Color(0xffFABC8A);
  static const color_8B8B98 = Color(0xff8B8B98);
  static const color_FFF1F2 = Color(0xffFFF1F2);
  static const color_F22F40 = Color(0xffF22F40);
  static const color_FEFEFE = Color(0xffFEFEFE);
  static const color_AFAFAF = Color(0xffAFAFAF);
  static const color_FE0303 = Color(0xffFE0303);
  static const color_AEAFB5 = Color(0xffAEAFB5);
  static const color_151515 = Color(0xff151515);
  static const color_8F8F8F = Color(0xff8F8F8F);
  static const color_E9EFFC = Color(0xffE9EFFC);
  static const color_E7E7E7 = Color(0xffE7E7E7);
  static const color_2D2D2D = Color(0xff2D2D2D);
  static const color_1F1F1F = Color(0xff1F1F1F);
  static const color_181818 = Color(0xff181818);
  static const color_CFCFCF = Color(0xffCFCFCF);
  static const color_2C2C2C = Color(0xff2C2C2C);
  static const color_FF5C5C = Color(0xffFF5C5C);
  static const color_393939 = Color(0xff393939);
  static const color_292A31 = Color(0xff292A31);
  static const color_2B2B2B = Color(0xff2B2B2B);
  static const color_959595 = Color(0xff959595);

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
  static const color_F43670 = Color(0xffF43670);
  static const color_D2D2D2 = Color(0xffD2D2D2);
  static const color_E9E9E9 = Color(0xffE9E9E9);
  static const color_FF9000 = Color(0xffFF9000);
  static const color_212121 = Color(0xff212121);
  static const color_161616 = Color(0xff161616);
  static const color_3B3B3B = Color(0xff3B3B3B);
  static const color_8d5527 = Color(0xff8d5527);
  static const color_A1A1A1 = Color(0xffA1A1A1);
  static const color_252525 = Color(0xff252525);
  static const color_F3C5A7 = Color(0xfff3c5a7);
  static const color_27d4d0 = Color(0xff27d4d0);
  static const color_29a9ec = Color(0xff29a9ec);
  static const color_ef9225 = Color(0xffef9225);
  static const color_DFF0FE = Color(0xffDFF0FE);
  static const color_40132D = Color(0xff40132D);
  static const color_F7F7F7 = Color(0xffF7F7F7);
  static const color_858585 = Color(0xff858585);
  static const color_FF4240 = Color(0xffFF4240);
  static const color_2e2e3a = Color(0xff2e2e3a);
  static const color_282d35 = Color(0xff282d35);
  static const color_b4b5b9 = Color(0xffb4b5b9);
  static const color_bababa = Color(0xffbababa);
  static const color_20252c = Color(0xff20252c);
  static const color_7e7e7e = Color(0xff7e7e7e);
  static const color_b9b9b9 = Color(0xffb9b9b9);
  static const color_22046a = Color(0xff22046a);
  static const color_31046a = Color(0x8931046a);
  static const color_3b1616 = Color(0x003b1616);
  static const color_919192 = Color(0xff919192);
  static const color_202123 = Color(0xff202123);
  static const color_282828 = Color(0xff282828);
  static const color_ededed = Color(0xffededed);
  static const color_24d4d0 = Color(0xff24d4d0);
  static const color_ff8e00 = Color(0xffff8e00);
  static const color_fff6e2 = Color(0xfffff6e2);
  static const color_ff6e67 = Color(0xffff6e67);
  static const color_ff6969 = Color(0xffff6969);
  static const color_ff7e5d = Color(0xffff7e5d);
  static const color_262626 = Color(0xff262626);
  static const color_474747 = Color(0xff474747);
  static const color_eafafb = Color(0xffeafafb);
  static const color_D8D8D8 = Color(0xffd8d8d8);
  static const color_525252 = Color(0xff525252);
  static const color_16be59 = Color(0xff16be59);
  static const color_ff9372 = Color(0xffff9372);
  static const color_ffffb3 = Color(0xffffffb3);
  static const color_E9FEFE = Color(0xffE9FEFE);
  static const color_f1f1f1 = Color(0xfff1f1f1);
  static const color_f4f4f4 = Color(0xfff4f4f4);
  static const color_e2e2e2 = Color(0xffe2e2e2);
  static const color_1a1a1a = Color(0xff1a1a1a);
  static const color_979797 = Color(0xff979797);
  static const color_e5fffe = Color(0xffe5fffe);
  static const color_F75159 = Color(0xffF75159);
  static const color_7651A2 = Color(0xff7651A2);
  static const color_ffd05c = Color(0xffffd05c);
  static const color_ffc864 = Color(0xffffc864);
  static const color_500000 = Color(0xff500000);
  static const color_fffee8 = Color(0xfffffee8);
  static const color_ffe9b5 = Color(0xffffe9b5);
  static const color_FDA836 = Color(0xffFDA836);
  static const color_48d066 = Color(0xFF48d066);
  static const color_6A6A6A = Color(0xFF6A6A6A);
  static const color_FFEAC2 = Color(0xFFFFEAC2);
  static const color_845ffe = Color(0xFF845ffe);
  static const color_e143e4 = Color(0xFFe143e4);
  static const color_c2c2c2 = Color(0xFFc2c2c2);
  static const color_BCBCBC = Color(0xFFBCBCBC);
  static const color_614b48 = Color(0xFF614b48);
  static const color_fe92e2 = Color(0xFFfe92e2);
  static const color_feb197 = Color(0xFFfeb197);
  static const color_fe71a1 = Color(0xFFfe71a1);
  static const color_ffe9e8 = Color(0xffffe9e8);
  static const color_a4a4a4 = Color(0xffa4a4a4);
  static const color_FAFAFA = Color(0xffFAFAFA);

  static const color_EEFCFC = Color(0xffEEFCFC);
  static const color_4B4B4B = Color(0xff4b4b4b);
  static const color_FFBD78 = Color(0xffFFBD78);

  // 不透明度50%
  static const Color translucent_46 = Color(0x75000000);
  static const Color translucent_50 = Color(0x80000000);

  static const Color color_323232 = Color(0xff323232);
}
