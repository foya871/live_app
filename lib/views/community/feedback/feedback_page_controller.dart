import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/components/easy_toast.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/feedback_release_model.dart';

class FeedbackPageController extends GetxController {
  TextEditingController contentEditingController = TextEditingController();
  FocusNode contentFocusNode = FocusNode();
  var feedbackRelease = FeedbackReleaseModel.fromJson({}).obs;
  var number = 0.obs;
  var feedbackTxt = ''.obs;

  @override
  void onClose() {
    contentEditingController.dispose();
    contentFocusNode.dispose();
    super.onClose();
  }

  Future updateNumber() async {
    number.value = contentEditingController.text.length;
  }

  Future addImages(List<String> images) async {
    feedbackRelease.value.images = images;
  }

  Future release() async {
    if (feedbackRelease.value.feedbackType == '') {
      EasyToast.show('请选择反馈类型');
      return;
    }

    if (contentEditingController.text == '') {
      EasyToast.show('请描述反馈信息');
      return;
    }

    feedbackRelease.value.feedbackDesc = contentEditingController.text;

    ///发布反馈
    final result = await Api.feedbackRelease(model: feedbackRelease.value);
    if (result) {
      EasyToast.show('反馈成功');
      Get.back();
    }
  }
}
