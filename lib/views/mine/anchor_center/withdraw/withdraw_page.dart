import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/easy_button.dart';
import 'package:live_app/utils/extension.dart';

import '../../../../assets/app_color.dart';
import '../../../../components/text_view.dart';
import 'withdraw_page_controller.dart';

class WithdrawPage extends GetView<WithdrawPageController> {
  const WithdrawPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_FEFEFE,
      appBar: AppBar(title: const Text('提现')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///head
        AppBgView(
          height: 80.w,
          radius: 12.w,
          backgroundColor: AppColor.color_eafafb,
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() => TextView(
                    text: "${controller.userService.assets.gold ?? 0}",
                    color: AppColor.color_262626,
                    fontSize: 26.w,
                    fontWeight: FontWeight.w500,
                  )),
              TextView(
                text: "可提现收益",
                color: AppColor.color_27d4d0,
                fontSize: 14.w,
              ),
            ],
          ),
        ),
        20.verticalSpace,
        TextView(text: "提现金额", color: AppColor.color_262626, fontSize: 16.w)
            .paddingHorizontal(15.w),
        10.verticalSpace,
        AppBgView(
          height: 40.w,
          radius: 8.w,
          backgroundColor: AppColor.color_F5F5F5,
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: TextField(
            controller: controller.amountController,
            keyboardType: TextInputType.number,
            style: TextStyle(color: AppColor.color_262626, fontSize: 16.w),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "请输入提现金额",
              hintStyle: TextStyle(
                color: AppColor.color_858585,
                fontSize: 16.w,
              ),
            ),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r"^\d+")),
            ],
          ),
        ),

        ///选择提现方式
        20.verticalSpace,
        TextView(text: "选择提现方式", color: AppColor.color_262626, fontSize: 16.w)
            .paddingHorizontal(15.w),
        10.verticalSpace,
        Obx(() => _buildPayTypeItemView("支付宝", controller.aliAccount.value,
            controller.aliAccount.value.isNotEmpty)),
        10.verticalSpace,
        Obx(() => _buildPayTypeItemView("USDT", controller.usdtAccount.value,
            controller.usdtAccount.value.isNotEmpty)),

        ///温馨提示
        20.verticalSpace,
        TextView(
          text: "温馨提示：提现方式一经绑定并且提交申请后，更换需联系官方客服进行操作，为避免您财产损失请仔细核对！",
          color: AppColor.color_919192,
          fontSize: 14.w,
        ).paddingHorizontal(15.w),
        30.verticalSpace,
        EasyButton(
          "提交申请",
          textStyle: TextStyle(
            fontSize: 15.w,
            color: AppColor.white,
          ),
          height: 40.w,
          borderRadius: BorderRadius.circular(8.w),
          backgroundColor: AppColor.color_27d4d0,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          onTap: () async {
            await controller.submit();
          },
        ).paddingSymmetric(horizontal: 15.w, vertical: 10.w)
      ],
    );
  }

  _buildPayTypeItemView(String title, String account, bool isBind) {
    return AppBgView(
      // height: 40.w,
      radius: 8.w,
      constraints: BoxConstraints(minHeight: 40.w),
      backgroundColor: AppColor.color_F5F5F5,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
      child: Row(
        children: [
          TextView(
            text: title,
            color: AppColor.black,
            fontSize: 14.w,
            fontWeight: FontWeight.w600,
          ),
          15.horizontalSpace,
          Expanded(
              child: TextView(
            text: account,
            color: AppColor.color_666666,
            fontSize: 12.w,
            // maxLines: 1,
            // overflow: TextOverflow.ellipsis,
          )),
          10.horizontalSpace,
          Row(
            children: [
              isBind
                  ? TextView(
                      text: "去编辑",
                      color: AppColor.color_27d4d0,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w600,
                    )
                  : TextView(
                      text: "去绑定",
                      color: AppColor.color_27d4d0,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w600,
                    ),
              5.horizontalSpace,
              Icon(
                Icons.arrow_forward_ios,
                size: 16.w,
                color: isBind ? AppColor.transparent : AppColor.color_27d4d0,
              ),
            ],
          ).onTap(() {
            showBindDialog(title, account);
          }),
        ],
      ),
    );
  }

  showBindDialog(String title, String account) {
    TextEditingController textEditingController = TextEditingController();
    textEditingController.text = account;
    showAlertDialog(
      Get.context!,
      clickMaskDismiss: true,
      title: "绑定$title",
      isSingleButton: true,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: title == "USDT" ? "USDT钱包地址" : "支付宝账号",
            color: AppColor.color_262626,
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          ),
          15.verticalSpace,
          TextField(
            controller: textEditingController,
            style: TextStyle(color: AppColor.color_262626, fontSize: 14.w),
            decoration: InputDecoration(
              hintText: title == "USDT" ? "请输入（TRC20）钱包地址" : "请输入支付宝账户",
              hintStyle:
                  TextStyle(color: AppColor.color_919192, fontSize: 12.w),
              border: InputBorder.none,
            ),
          ),
          Container(color: AppColor.color_e2e2e2, height: 1.w),
          25.verticalSpace,
          TextView(
            text: title == "USDT"
                ? "提现须知\n\n"
                    "1，钱包地址必须为（TRC20）地址，请谨慎填写，因填写错误导致未收到提现金额，平台不予负责您的金额损失\n\n"
                    "2，实际到账金额已当时打款汇率为准"
                : "提现须知\n\n"
                    "1，建议绑定本人支付宝账户，绑定前请仔细核对\n\n"
                    "2，支付宝提现需扣除5%手续费",
            color: AppColor.color_999999,
            fontSize: 14.w,
          ),
          30.verticalSpace,
          Container(
            width: double.infinity,
            alignment: Alignment.center,
            child: TextView(
              text: "请仔细核对，确认无误在进行绑定",
              color: AppColor.color_F75159,
              fontSize: 12.w,
            ),
          ),
        ],
      ),
      showRightImageBg: false,
      rightText: '我已确认无误，立即绑定',
      contentSpace: 10.verticalSpace,
      rightTextStyle: TextStyle(
        color: AppColor.white,
        fontSize: 14.w,
        fontWeight: FontWeight.w500,
      ),
      onRightButton: () {
        final text = textEditingController.text.trim();
        if (text.isEmpty) {
          showToast("请输入${title == "USDT" ? "USDT钱包地址" : "支付宝账号"}");
          return;
        }
        if (title == "USDT") {
          controller.usdtAccount.value = text;
        } else {
          controller.aliAccount.value = text;
        }
      },
    );
  }
}
