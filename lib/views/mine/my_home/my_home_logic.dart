import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../model/user/user_info_model.dart';
import '../../../services/user_service.dart';
import 'my_home_state.dart';

class MyHomeLogic extends GetxController with GetTickerProviderStateMixin{
  final MyHomeState state = MyHomeState();
  var refreshController = EasyRefreshController(controlFinishRefresh: true,controlFinishLoad: true);
  var userService = Get.find<UserService>();

  @override
  void onInit() {
    // state.userId = Get.arguments;
    state.userId = userService.user.userId ?? 0;
    getUserInfo();

    getDynamicPersonList(true);
    super.onInit();
  }


  void getUserInfo() {
    Api.getUserInfo(state.userId).then((result){
      // state.nickName.value = result?.nickName ?? '';
      state.user.value = result ?? UserInfo();
      state.user.refresh();
      var tabs = List<String>.empty(growable: true);
      tabs.addAll(['动态','树洞','视频']);
      if(result?.hasFansGroup == true){
        tabs.add('粉丝团');
      }
      state.tabs.assignAll(tabs);
      state.tabController = TabController(length: state.tabs.length, vsync: this)
        ..addListener((){
          state.tabIndex.value = state.tabController!.index;
          if(!state.tabController!.indexIsChanging){
            if(state.tabIndex.value == 2){
              getVideoPersonList(true);
            }else {
              getDynamicPersonList(true);
            }
          }
        });
    });
  }

  var page = 1;
  bool request = false;
  void getDynamicPersonList(bool refresh){
    if(request) return;
    request = true;
    if(refresh){
      page = 1;
    }
    ///是否粉丝专属
    var featuredOrFans = state.tabIndex.value == 3;
    /// 类型 1-动态，2-树洞
    var type = state.tabIndex.value == 0 ? 1:2;
    Api.getDynamicPersonList(page,10,state.userId,type,featuredOrFans,1).then((result){
      page++;
      if(refresh){
        state.dynamics.assignAll(result ?? []);
        refreshController.finishRefresh();
      } else {
        state.dynamics.addAll(result ?? []);
        refreshController.finishLoad();
      }
      request = false;
    },onError: (e){
      request = false;
    });
  }

  var videoPage = 1;
  bool videoRequest = false;
  void getVideoPersonList(bool refresh){
    if(videoRequest) return;
    videoRequest = true;
    if(refresh){
      videoPage = 1;
    }
    Api.fetchRelatedVideoListById(userId: state.userId).then((result){
      videoPage++;
      if(refresh){
        state.videos.assignAll(result ?? []);
        refreshController.finishRefresh();
      } else {
        state.videos.addAll(result ?? []);
        refreshController.finishLoad();
      }
      videoRequest = false;
    },onError: (e){
      videoRequest = false;
    });
  }



  ///关注取关
  void userAttention(){
    Api.communityAttention(toUserId: state.userId,isAttention: state.user.value.attention == true).then((result){
      state.user.value.attention = state.user.value.attention == false;
      state.user.refresh();
    });
  }


  void editNickName(String nackname){
    Api.updateUserInfo({"nickName":nackname}).then((response) {
      if (response) {
        showToast("修改成功");
        userService.updateAPIUserInfo();
        Get.back();
      }
    });
  }

}
