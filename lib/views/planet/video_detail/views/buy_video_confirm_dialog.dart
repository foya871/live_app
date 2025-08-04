import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/easy_button.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/popup/dialog/abstract_dialog.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';

class BuyVideoConfirmDialog extends AbstractDialog {
  BuyVideoConfirmDialog({
    required this.price,
    required this.diamond,
    required this.ensureAction,
  }) : super(
          borderRadius: Styles.borderRadius.all(18.w),
          backgroundColor: Colors.transparent,
        );
  final double price;
  final double diamond;
  final Callback ensureAction;

  _buildItem(
      String title, String? value, String actionTitle, Callback? isAction) {
    return Row(
      children: [
        TextView(
          text: title,
          color: COLOR.color_919192,
          fontSize: 12.w,
          fontWeight: FontWeight.w500,
        ),
        if (value != null)
          TextView(
            text: value,
            color: Colors.black,
            fontSize: 12.w,
            fontWeight: FontWeight.w500,
          ),
        const Spacer(),
        isAction != null
            ? Row(
                children: [
                  TextView(
                    text: actionTitle,
                    color: COLOR.color_27d4d0,
                    fontSize: 12.w,
                    fontWeight: FontWeight.w500,
                  ),
                  ImageView(
                    src: AppImagePath.community_arrow_blue,
                    width: 12.w,
                    height: 12.w,
                  )
                ],
              ).onOpaqueTap(() {})
            : TextView(
                text: actionTitle,
                color: COLOR.color_27d4d0,
                fontSize: 12.w,
                fontWeight: FontWeight.w500,
              ),
      ],
    );
  }

  @override
  Widget build() {
    final UserService userService = Get.find();
    final goldNum = userService.assets.gold ?? 0;
    final diamondDiscount = (diamond / 10).toInt();
    final finalyPrice = max(price - diamondDiscount, 0);
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        IntrinsicHeight(
          child: AppBgView(
            margin: EdgeInsets.only(top: 16.w),
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            backgroundColor: Colors.white,
            borderRadius: BorderRadius.circular(18.w),
            width: 300.w,
            child: Column(
              spacing: 16.w,
              children: [
                4.w.verticalSpace,
                Align(
                  alignment: Alignment.centerRight,
                  child: ImageView(
                    src: AppImagePath.community_dialog_close,
                    width: 10.5.w,
                    height: 12.w,
                  ).onOpaqueTap(() {
                    Get.back();
                  }),
                ),
                6.w.verticalSpace,
                TextView(
                  text: "购买金币视频",
                  color: Colors.black,
                  fontSize: 16.w,
                ),
                3.w.verticalSpace,
                _buildItem("金币余额：", "$goldNum", "立即充值", () {
                  Get.toWallet();
                }),
                _buildItem("帖子价格", null, "$price金币", null),
                _buildItem("您当前不享受折扣优惠", null, "购买 VIP 享受折扣", () {
                  Get.toWallet();
                }),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextView(
                      text: "钻石抵扣",
                      color: COLOR.color_919192,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500,
                    ),
                    TextView(
                      text: "$diamondDiscount",
                      color: COLOR.color_ff6969,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                TextView(
                  text:
                      "--------------------------------------------------------------------",
                  color: COLOR.color_919192,
                  fontSize: 12.w,
                  fontWeight: FontWeight.w500,
                  maxLines: 1,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 19.w,
                  children: [
                    TextView(
                      text: "实际支付",
                      color: Colors.black,
                      fontSize: 20.w,
                      fontWeight: FontWeight.w600,
                    ),
                    TextView(
                      text: "$finalyPrice金币",
                      color: COLOR.color_FF8E00,
                      fontSize: 20.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                3.w.verticalSpace,
                EasyButton(
                  "确认购买",
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 14.w,
                  ),
                  width: 240.w,
                  height: 38.w,
                  borderRadius: BorderRadius.circular(38.w),
                  backgroundColor: COLOR.color_27d4d0,
                  onTap: () {
                    ensureAction();
                  },
                ),
                7.w.verticalSpace,
              ],
            ),
          ),
        ),
        ImageView(
          src: AppImagePath.planet_ic_gold_coin,
          width: 84.w,
          height: 75.w,
        ),
      ],
    );
  }
}
