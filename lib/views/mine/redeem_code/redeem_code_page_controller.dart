import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/services/user_service.dart';

import '../../../assets/app_color.dart';

class RedeemCodePageController extends GetxController {
  final userService = Get.find<UserService>();
  TextEditingController textEditingController = TextEditingController();

  startExchange() {
    final code = textEditingController.text.trim();
    if (code.isEmpty) {
      showToast('请输入兑换码');
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = await Api.exchangeCode(code);
          if (result) {
            userService.updateAll();
            showAlertDialog(
              Get.context!,
              height: 287.w,
              backgroundColor: AppColor.transparent,
              backgroundImage: AppImagePath.app_default_dialog_bg,
              fit: BoxFit.fill,
              topSpace: 110.verticalSpace,
              titleSpace: 15.verticalSpace,
              title: '兑换成功',
              message: '恭喜您使用兑换码成功兑换',
              messageTextColor: AppColor.color_ff6969,
              isSingleButton: true,
              rightImage: AppImagePath.app_default_button_bg,
              onRightButton: () {
                Get.back();
              },
            );
          }
        });
  }
}
