import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/model/video_base_model.dart';

import '../../../model/planet/dynamic_model.dart';
import '../../../model/user/user_info_model.dart';

class MyHomeState {
  MyHomeState() {
    ///Initialize variables
  }


  late int userId;

  var tabs = RxList<String>.empty(growable: true);
  TabController? tabController;

  var user = UserInfo().obs;
  // var nickName = "".obs;
  var editNickName = false.obs;
  var focusNode = FocusNode();
  var editController = TextEditingController();
  ///TAB索引
  var tabIndex = 0.obs;

  ///动态/树洞/粉丝团列表
  var dynamics = RxList<DynamicModel>.empty(growable: true);

  ///视频列表
  var videos = RxList<VideoBaseModel>.empty(growable: true);


}
