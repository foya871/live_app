import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/utils/logger.dart';
import 'package:tuple/tuple.dart';

class ApplyAnchorPageController extends GetxController {
  TextEditingController ageController = TextEditingController();
  TextEditingController infoController = TextEditingController();
  List<String> imagePath = [];
  Tuple2<String, String> video = const Tuple2("", "");

  ///是否露脸
  var isShowFace = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  ///提交
  void submit() {
    String age = ageController.text.trim();
    if (age.isEmpty) {
      showToast("请输入年龄");
      return;
    }
    String info = infoController.text.trim();
    if (info.isEmpty) {
      showToast("请输入简介");
      return;
    }
    logger.i("imagePath:$imagePath");
    if (imagePath.isEmpty && video.item1.isEmpty && video.item2.isEmpty) {
      showToast("请上传图片或者视频");
      return;
    }
    Api.applyAnchor(
      age: age,
      images: imagePath,
      info: info,
      showFace: isShowFace.value,
      video: video,
    ).then((value) {
      if (value) {
        showToast("提交成功");
        Get.back();
      }
    });
  }
}
