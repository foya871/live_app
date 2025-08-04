import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/services/app_service.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/views/planet/ai/common/ai_tip_dialog_view.dart';

import '../../common/ai_enum.dart';
import '../../common/ai_utils.dart';

class PicturesRemovalClothesPageController extends GetxController {
  final userService = Get.find<UserService>();
  final appService = Get.find<AppService>();

  var price = 10.0;
  Uint8List? imageBytes;
  var progress = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  uploadMake() {
    if (imageBytes != null && imageBytes!.isNotEmpty) {
      showAlertDialog(
        Get.context!,
        title: "请选择一张清晰人脸照",
        content: const AiTipDialogView(),
        leftText: "不同意",
        rightText: "同意并上传",
        onRightButton: () {
          AiUtils.makeChangeFace(
            aiType: AiType.clothesPicture,
            stencilId: "",
            costGold: appService.aiEntrance.rcPrice,
            imageBytes: imageBytes!,
          );
        },
      );
    } else {
      showAlertDialog(
        Get.context!,
        title: "温馨提示",
        message: "先上传人脸照片才可以使用",
      );
    }
  }
}
