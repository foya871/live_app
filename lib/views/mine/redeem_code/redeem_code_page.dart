import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/app_utils.dart';
import 'package:live_app/utils/extension.dart';

import 'redeem_code_page_controller.dart';

class RedeemCodePage extends GetView<RedeemCodePageController> {
  const RedeemCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TextView(text: "兑换码")),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          20.verticalSpace,
          AppBgView(
            height: 40.w,
            radius: 20.w,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            backgroundColor: AppColor.color_f4f4f4,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.textEditingController,
                    style: TextStyle(
                      color: AppColor.color_333333,
                      fontSize: 14.w,
                    ),
                    decoration: InputDecoration(
                      hintText: "请输入兑换码",
                      hintStyle: TextStyle(
                        color: AppColor.color_999999,
                        fontSize: 14.w,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10.w),
                    ),
                  ),
                ),
                TextView(
                  text: '粘贴',
                  fontSize: 14.w,
                  color: AppColor.color_27d4d0,
                ).onOpaqueTap(() async {
                  controller.textEditingController.text =
                      await AppUtils.paste();
                }),
              ],
            ),
          ),
          30.verticalSpace,
          AppBgView(
            height: 40.w,
            radius: 20.w,
            imagePath: AppImagePath.app_default_button_bg,
            text: "确认",
            textSize: 14.w,
            textColor: AppColor.white,
            onTap: () => controller.startExchange(),
          ),
        ],
      ).marginHorizontal(20.w),
    );
  }
}
