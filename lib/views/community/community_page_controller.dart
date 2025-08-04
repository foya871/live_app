import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../components/easy_animate_expandable_button.dart';
import '../../http/api/api.dart';
import '../../model/community/community_topic_model.dart';
import '../../model/mine/share_link_model.dart';

class CommunityPageController extends GetxController
    with GetTickerProviderStateMixin {
  List<Tab> tabs = const [
    Tab(text: '关注'),
    Tab(text: '精选'),
    Tab(text: '最新'),
  ];
  var topics = <CommunityTopicModel>[].obs;
  var shareResp = ShareRespModel.fromJson({}).obs;
  final aiButtonController = EasyAnimateExpandableButtonController();

  AudioPlayer? _currentPlayer;
  RxBool isPlaying = false.obs;
  String? currentAudioUrl;

  late TabController tabController = TabController(
    length: 3,
    vsync: this,
    initialIndex: 1,
  );

  var screenWidth = 0.0.obs;

  @override
  onReady() {
    getHotTopic();
    getShareLink();
  }

  @override
  void onClose() {
    tabController.dispose();
    _currentPlayer?.dispose();
    super.onClose();
  }

  Future getHotTopic() async {
    final result = await Api.getHotTopic();

    if (result != null) {
      List<CommunityTopicModel> list = [];
      list = result;
      if (list.isNotEmpty && list.length > 6) {
        list = list.sublist(0, 6);
      }
      topics.value = list;
    }
  }

  Future getShareLink() async {
    final result = await Api.getShareLink();

    if (result != null) {
      shareResp.value = result;
    }
  }

  void playAudio(String url) async {
    if (_currentPlayer != null && currentAudioUrl == url) {
      // 如果当前音频正在播放，暂停
      await _currentPlayer!.pause();
      isPlaying.value = false;
      currentAudioUrl = null;
      return;
    }

    // 停止之前的音频
    _currentPlayer?.stop();
    _currentPlayer = AudioPlayer();
    currentAudioUrl = url;

    // 播放新音频
    await _currentPlayer!.play(UrlSource(url));
    isPlaying.value = true;

    // 播放完成时自动更新状态
    _currentPlayer!.onPlayerComplete.listen((event) {
      isPlaying.value = false;
      currentAudioUrl = null;
    });
  }

  void stopAudio() {
    _currentPlayer?.stop();
    isPlaying.value = false;
    currentAudioUrl = null;
  }
}
