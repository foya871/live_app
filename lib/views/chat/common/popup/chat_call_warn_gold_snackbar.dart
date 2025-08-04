import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/easy_button.dart';
import '../../../../routes/app_routes_jump.dart';
import '../../../../utils/color.dart';

class ChatCallWarnGoldSnackbar {
  ChatCallWarnGoldSnackbar();
  Widget _buildLeft() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '您的钱包还能通话60s',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            '是否前往充值保持通话',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 12.w,
            ),
          ),
        ],
      );

  Widget _buildRight() => EasyButton.child(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '去充值',
              style: TextStyle(color: COLOR.chatPrimary, fontSize: 12.w),
            ),
            Text(
              '充值不会断开通话',
              style: TextStyle(color: COLOR.color_A4A4A4, fontSize: 10.w),
            ),
          ],
        ),
        backgroundColor: COLOR.white,
        borderRadius: Styles.borderRadius.all(20.w),
        width: 114.w,
        height: 40.w,
      );

  void show() {
    Get.snackbar(
      '',
      '',
      borderRadius: 8.w,
      backgroundColor: COLOR.chatPrimary,
      padding: EdgeInsets.symmetric(vertical: 14.w, horizontal: 14.w),
      duration: const Duration(seconds: 5),
      titleText: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLeft(),
          _buildRight(),
        ],
      ),
      messageText: const SizedBox.shrink(),
      onTap: (snack) => Get.toWallet(),
    );
  }
}
