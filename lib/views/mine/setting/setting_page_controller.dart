import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/http/api/login.dart';
import 'package:live_app/services/storage_service.dart';
import '../../../services/user_service.dart';

class SettingPageController extends GetxController {
  final userService = Get.find<UserService>();
  final storageService = Get.find<StorageService>();
  TextEditingController accountController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  loginOrRegisterAction({required bool isChange}) {
    final account = accountController.text;
    if (account.isEmpty) {
      showToast("请输入账号");
      return;
    }
    final password = passwordController.text;
    if (password.isEmpty) {
      showToast("请输入密码");
      return;
    }
    loginByAccount(
      account,
      password,
      isChange,
    ).then((response) {
      if (response != null && response.token != null) {
        storageService.saveUserInfo(response);

        ///在线客服是根据用户有所变化的
        Api.getOnlineService().then((result) {
          if (result != null) {
            if (isChange) {
              storageService.setOneLineApI(result.signUrl ?? "");
              showToast("绑定成功");
            }
            Get.back();
          }
        });
      } else {
        showToast("登录失败");
      }
    });
  }
}
