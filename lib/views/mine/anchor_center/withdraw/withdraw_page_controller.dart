import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/logger.dart';

class WithdrawPageController extends GetxController {
  final userService = Get.find<UserService>();
  TextEditingController amountController = TextEditingController();
  var aliAccount = "".obs;
  var usdtAccount = "".obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  Future submit() async {
    String amount = amountController.text.trim();
    if (amount.isEmpty) {
      showToast("请输入提现金额");
      return;
    }
    if (double.parse(amount) <= 0) {
      showToast("提现金额必须大于0");
      return;
    }
    if (double.parse(amount) > (userService.assets.gold ?? 0)) {
      showToast("提现金额不能大于可提现收益");
      return;
    }
    if (aliAccount.value.isEmpty && usdtAccount.value.isEmpty) {
      showToast("请绑定提现账号");
      return;
    }
    final type = usdtAccount.value.isNotEmpty ? 4 : 1;
    final value = await Api.applyWithdraw(
      type: type,
      account: type == 4 ? usdtAccount.value : aliAccount.value,
      amount: double.parse(amount),
    );
    if (value) {
      showToast("提交成功");
      Get.back();
    }
  }
}
