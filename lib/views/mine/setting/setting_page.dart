import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/extension.dart';

import '../../../services/user_service.dart';
import 'setting_page_controller.dart';

class SettingPage extends GetView<SettingPageController> {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("设置")),
      body: _buildBodyView(),
    );
  }

  Widget _builtBtn(
      {required double width, String title = '注册账号', VoidCallback? onTap}) {
    return AppBgView(
      height: 40.w,
      radius: 20.w,
      width: width,
      imagePath: AppImagePath.app_default_button_bg,
      text: title,
      textColor: AppColor.white,
      textSize: 14.w,
      onTap: () => onTap?.call(),
    );
  }

  _buildBodyView() {
    final hasAcc = Get.find<UserService>().user.account?.isNotEmpty == true;
    return SingleChildScrollView(
      child: Column(
        children: [
          40.verticalSpace,
          ImageView(
            src: controller.userService.user.logo ?? "",
            height: 84.w,
            width: 84.w,
            borderRadius: BorderRadius.circular(42.w),
            defaultPlace: AppImagePath.app_default_avatar,
          ),
          50.verticalSpace,
          _buildTitleInputView(
            "账号",
            controller.accountController,
            inputFormatters: [
              FilteringTextInputFormatter.deny(
                  RegExp(r'[\u4E00-\u9FFF\u3000-\u303F]')),
              LengthLimitingTextInputFormatter(20)
            ],
          ),
          10.verticalSpace,
          _buildDivider(),
          10.verticalSpace,
          _buildTitleInputView("密码", controller.passwordController),
          10.verticalSpace,
          _buildDivider(),
          100.verticalSpace,
          SizedBox(
            height: 40.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (!hasAcc)
                  _builtBtn(
                      width: 140.w,
                      onTap: () =>
                          controller.loginOrRegisterAction(isChange: false)),
                _builtBtn(
                  width: hasAcc ? 300.w : 140.w,
                  title: '切换账号',
                  onTap: () {
                    showAlertDialog(
                      Get.context!,
                      title: "是否确定切换账号",
                      message: "切换账号不会删除当前账号数据可随时切换回来，是否切换账号？",
                      onRightButton: () {
                        controller.loginOrRegisterAction(isChange: true);
                      },
                    );
                  },
                )
              ],
            ),
          )
        ],
      ).marginHorizontal(30.w),
    );
  }

  _buildTitleInputView(
    String title,
    TextEditingController controller, {
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Row(
      children: [
        TextView(
          text: title,
          fontSize: 16.w,
          color: AppColor.color_333333,
        ),
        35.horizontalSpace,
        Expanded(
          child: TextField(
            controller: controller,
            style: TextStyle(
              color: AppColor.color_333333,
              fontSize: 16.w,
            ),
            obscureText: title == "密码",
            inputFormatters: inputFormatters,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "请输入$title",
              hintStyle: TextStyle(
                color: AppColor.color_999999,
                fontSize: 16.w,
              ),
            ),
          ),
        ),
      ],
    );
  }

  _buildDivider() {
    return Container(height: 1.w, color: AppColor.color_F0F0F0);
  }
}
