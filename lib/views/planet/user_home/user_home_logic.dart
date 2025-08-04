import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../model/user/user_info_model.dart';
import '../../../tencent_cloud/tencent_cloud_chat_utils_ex.dart';
import 'user_home_state.dart';

class UserHomeLogic extends GetxController with GetTickerProviderStateMixin {
  final UserHomeState state = UserHomeState();
  var refreshController = EasyRefreshController(
      controlFinishRefresh: true, controlFinishLoad: true);

  @override
  void onInit() {
    state.userId = Get.arguments;
    loadData();
    super.onInit();
  }

  @override
  void onClose() {
    state.dispose();
    refreshController.dispose();
  }

  void loadData() {
    getUserInfo();
    getDynamicPersonList(true);
  }

  void getUserInfo() {
    Api.getUserInfo(state.userId).then((result) {
      state.nickName.value = result?.nickName ?? '';
      state.user.value = result ?? UserInfo();
      state.user.refresh();
      var tabs = List<String>.empty(growable: true)..add('动态');
      if (result?.hasFansGroup == true) {
        tabs.add('粉丝团');
      }

      state.tabs.assignAll(tabs);
      state.tabController =
          TabController(length: state.tabs.length, vsync: this)
            ..addListener(() {
              state.tabIndex.value = state.tabController!.index;
              if (!state.tabController!.indexIsChanging) {
                getDynamicPersonList(true);
              }
            });
    });
  }

  void onTapVideoCall() async {
    if ((state.user.value.userId ?? 0) == 0) return;
    TencentCloudChatUtilsEx.startC2CVideoCall(state.userId);
  }

  var page = 1;
  bool request = false;
  void getDynamicPersonList(bool refresh) {
    if (request) return;
    request = true;
    if (refresh) {
      page = 1;
    }

    ///是否粉丝专属
    var featuredOrFans = state.tabIndex.value == 1;
    Api.getDynamicPersonList(page, 10, state.userId, 1, featuredOrFans, 1).then(
        (result) {
      page++;
      if (refresh) {
        state.list.assignAll(result ?? []);
        refreshController.finishRefresh();
      } else {
        state.list.addAll(result ?? []);
        refreshController.finishLoad();
      }
      request = false;
    }, onError: (e) {
      request = false;
    });
  }

  ///关注取关
  void userAttention() {
    Api.communityAttention(
            toUserId: state.userId,
            isAttention: state.user.value.attention == true)
        .then((result) {
      state.user.value.attention = state.user.value.attention == false;
      state.user.refresh();
    });
  }
}
