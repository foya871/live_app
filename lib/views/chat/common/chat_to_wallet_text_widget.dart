import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes_jump.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';

// 去充值>
class ChatToWalletTextWidget extends StatelessWidget {
  final VoidCallback? onTap;
  const ChatToWalletTextWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) => RichText(
        text: TextSpan(
          children: [
            TextSpan(
                text: '去充值',
                style: TextStyle(
                  textBaseline: TextBaseline.ideographic,
                  fontFamily: Icons.arrow_forward_ios.fontFamily,
                  color: COLOR.chatPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                )),
            WidgetSpan(
              child: Icon(
                Icons.arrow_forward_ios,
                color: COLOR.chatPrimary,
                size: 16.w,
              ),
            ),
          ],
        ),
      ).onTap(() {
        if (onTap != null) {
          onTap!();
        } else {
          Get.toWallet();
        }
      });
}
