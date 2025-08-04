import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/logger.dart';

class CreateFanGroupPageController extends GetxController {
  final userService = Get.find<UserService>();

  TextEditingController groupNameController = TextEditingController();
  TextEditingController monthlyPriceController = TextEditingController();
  TextEditingController seasonPriceController = TextEditingController();
  TextEditingController annualPriceController = TextEditingController();
  var hasFansGroup = false.obs;

  String groupCover = '';

  String groupName = '';
  String monthlyPrice = '';
  String seasonPrice = '';
  String annualPrice = '';

  @override
  void onInit() {
    logger.d( 'CreateFanGroupPageController onInit  ${Get.arguments}');
    hasFansGroup.value = Get.arguments;
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
    groupNameController.dispose();
    monthlyPriceController.dispose();
    seasonPriceController.dispose();
    annualPriceController.dispose();
  }

  @override
  void onReady() {
    super.onReady();
  }

  createFanGroup() async {
    if (groupCover.isEmpty) {
      showToast('请上传封面图');
      return;
    }
    groupName = groupNameController.text.trim();
    if (groupName.isEmpty) {
      showToast('请输入群名称');
      return;
    }
    monthlyPrice = monthlyPriceController.text.trim();
    if (monthlyPrice.isEmpty) {
      monthlyPrice = '0';
    }
    seasonPrice = seasonPriceController.text.trim();
    if (seasonPrice.isEmpty) {
      seasonPrice = '0';
    }
    annualPrice = annualPriceController.text.trim();
    if (annualPrice.isEmpty) {
      annualPrice = '0';
    }

    await FutureLoadingDialog.lazy(
      () async {
        final ok = await Api.fansGroupCreateOrEdit(
          hasFansGroup: hasFansGroup.value,
          groupAvatar: groupCover,
          groupName: groupName,
          monthlyPrice: int.parse(monthlyPrice),
          seasonPrice: int.parse(seasonPrice),
          annualPrice: int.parse(annualPrice),
        );
        if (!ok) return;
        if (!hasFansGroup.value) {
          // 刷新群ID
          await Get.find<UserService>().updateAPIUserInfo();
        }
        showToast('操作成功');
        Get.back();
      },
      tips: '操作中...',
    ).show();
  }
}
