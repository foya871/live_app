import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/components/easy_toast.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_release_model.dart';
import 'package:live_app/model/community/community_video_model.dart';

class CommunityReleaseTopicPageController extends GetxController {
  var communityRelease = CommunityReleaseModel.fromJson({}).obs;
  var video = CommunityVideoModel.fromJson({}).obs;

  TextEditingController contentEditingController = TextEditingController();
  TextEditingController priceEditingController = TextEditingController();
  FocusNode contentFocusNode = FocusNode();
  FocusNode priceFocusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  var priceInputFormatter =
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'));
  final int maxLength = 500;

  var screenWidth = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    contentFocusNode.addListener(() {
      if (contentFocusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onClose() {
    contentEditingController.dispose();
    priceEditingController.dispose();
    contentFocusNode.dispose();
    priceFocusNode.dispose();
    super.onClose();
  }

  Future addImages(List<String> images) async {
    communityRelease.value.images = images;
  }

  Future addCoverImg(List<String> images) async {
    communityRelease.value.coverImg = images;
  }

  Future addVideo(Map map) async {
    video.value.id = map["id"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
    communityRelease.value.video = video.value;
  }

  Future release() async {
    if (contentEditingController.text.isEmpty) {
      EasyToast.show('请输入内容');
      return;
    }

    communityRelease.value.title = contentEditingController.text;

    if (priceEditingController.text.isNotEmpty) {
      communityRelease.value.price =
          double.tryParse(priceEditingController.text) ?? 0.0;
    }

    if (communityRelease.value.video != null &&
        communityRelease.value.video!.videoUrl!.isNotEmpty) {
      communityRelease.value.dynamicType = 2;
    } else {
      communityRelease.value.dynamicType = 1;
    }

    communityRelease.value.classifyType = 2;

    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = Api.communityRelease(model: communityRelease.value);
          return result;
        });

    if (result) {
      EasyToast.show('发布成功, 请等待审核！');
      Get.back();
    }
  }
}
