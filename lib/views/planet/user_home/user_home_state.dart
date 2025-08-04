import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/model/anchor/call_relation_info_resp.dart';

import '../../../model/planet/dynamic_model.dart';
import '../../../model/user/user_info_model.dart';

class UserHomeState {
  UserHomeState() {
    ///Initialize variables
  }
  late int userId;

  var tabs = RxList<String>.empty(growable: true);
  TabController? tabController;

  var user = UserInfo().obs;
  var nickName = "".obs;
  ///TAB索引
  var tabIndex = 0.obs;

  ///动态列表
  var list = RxList<DynamicModel>.empty(growable: true);

  void dispose() {
    tabController?.dispose();
    tabController = null;
  }
}
