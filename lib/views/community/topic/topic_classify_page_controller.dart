import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/model/community/community_topic_model.dart';

class TopicClassifyPageController extends GetxController
    with GetTickerProviderStateMixin {
  var tabs = <CommunityTopicModel>[].obs;
  late TabController tabController;

  @override
  onReady() {
    tabs.add(CommunityTopicModel.addTopic('热门话题', 1));
    tabs.add(CommunityTopicModel.addTopic('全部话题', 2));
    tabController = TabController(length: tabs.length, vsync: this);
  }
}
