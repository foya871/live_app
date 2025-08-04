import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/components/easy_toast.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_audio_model.dart';
import 'package:live_app/model/community/community_release_model.dart';
import 'package:live_app/model/community/community_topic_model.dart';
import 'package:live_app/model/community/community_video_model.dart';
import 'package:live_app/services/user_service.dart';

class CommunityReleasePageController extends GetxController {
  var topics = <CommunityTopicModel>[].obs;
  var communityRelease = CommunityReleaseModel.fromJson({}).obs;
  var video = CommunityVideoModel.fromJson({}).obs;
  var audio = CommunityAudioModel.fromJson({}).obs;

  TextEditingController titleEditingController = TextEditingController();
  TextEditingController contentEditingController = TextEditingController();
  TextEditingController priceEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();
  FocusNode contentFocusNode = FocusNode();
  FocusNode priceFocusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  var priceInputFormatter =
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'));
  final int maxLength = 500;
  var number = 0.obs;
  var featuredOrFans = false.obs;

  final user = Get.find<UserService>().user;
  var screenWidth = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onClose() {
    titleEditingController.dispose();
    contentEditingController.dispose();
    priceEditingController.dispose();
    focusNode.dispose();
    contentFocusNode.dispose();
    priceFocusNode.dispose();
    super.onClose();
  }

  Future success(List<CommunityTopicModel> list) async {
    topics.value = list;

    var communityTopics = <String>[];
    for (int i = 0; i < list.length; i++) {
      if (list[i].name!.isNotEmpty) {
        communityTopics.add(list[i].name ?? '');
      }
    }
    communityRelease.value.topics = communityTopics;
  }

  Future addImages(List<String> images) async {
    communityRelease.value.images = images;
  }

  Future addCoverImg(List<String> images) async {
    communityRelease.value.coverImg = images;
  }

  Future changeSwitch() async {
    featuredOrFans.value = !featuredOrFans.value;
  }

  Future addVideo(Map map) async {
    video.value.id = map["id"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
    communityRelease.value.video = video.value;
  }

  Future addAudio(String audioUrl, int playTime) async {
    audio.value.audioUrl = audioUrl;
    audio.value.playTime = playTime;
    communityRelease.value.audio = audio.value;
  }

  Future updateNumber() async {
    number.value = contentEditingController.text.length;
  }

  Future release() async {
    if (communityRelease.value.topics == null) {
      EasyToast.show('请选择话题');
      return;
    }

    if (titleEditingController.text.isEmpty) {
      EasyToast.show('请输入标题');
      return;
    }

    communityRelease.value.featuredOrFans = featuredOrFans.value;

    communityRelease.value.title = titleEditingController.text;

    if (contentEditingController.text.isNotEmpty) {
      communityRelease.value.contentText = contentEditingController.text;
    }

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

    communityRelease.value.classifyType = 1;

    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = Api.communityRelease(model: communityRelease.value);
          return result;
        });

    if (result) {
      EasyToast.show('发布成功,请等待审核！');
      Get.back();
    }
  }
}
