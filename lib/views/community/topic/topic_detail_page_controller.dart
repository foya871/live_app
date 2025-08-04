import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_topic_model.dart';

class TopicDetailPageController extends GetxController
    with GetTickerProviderStateMixin {
  var communityTopic = CommunityTopicModel.fromJson({}).obs;
  var topic = ''.obs;
  List<String> tabs = ['最新', '最热'];
  late TabController tabController = TabController(
    length: 2,
    vsync: this,
  );

  @override
  void onInit() {
    super.onInit();
    if (Get.parameters.isNotEmpty) {
      topic.value = Get.parameters['topic'] ?? '';
      getTopicInfo(topic.value);
    }
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future getTopicInfo(String topic) async {
    final result = await Api.getTopicInfo(
      topic: topic,
    );

    if (result != null) {
      communityTopic.value = result;
    }
  }
}
