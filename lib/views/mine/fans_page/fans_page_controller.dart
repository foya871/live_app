import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/views/mine/fans_page/fans_refresh_controller.dart';
import 'package:tuple/tuple.dart';

class FansPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var tabIndex = 0.obs;
  final refreshController = Get.put(FansRefreshController());
  var fansCount = 0.obs;
  List<String> tabsData = ["关注", "好友", "粉丝"];

  changeMainTabIndex(int index) {}
  TabController? tabController;
  List<Tab> tabs = const [
    Tab(text: "我的VIP"),
    Tab(text: "充值金币"),
  ];


  var currentVipCard = Tuple3(1, 200, 500).obs;

  @override
  void onInit() {
    tabIndex.value = Get.arguments['tabInitIndex'] ?? 0;
    tabController = TabController(
        initialIndex: tabIndex.value, length: tabsData.length, vsync: this);
    loadResourceClassify();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void loadResourceClassify() async {
    Map<String, dynamic>? bodyMap = getBodyMap();
    Future.delayed(Duration(seconds: 2), () {
      refreshController.bodyParmas = getBodyMap();
      refreshController.refreshController.callRefresh();
    });

    Api.getAttentionList(bodyMap).then((resp) {
      refreshController.bodyParmas = getBodyMap();
      refreshController.refreshController.callRefresh();
    });
  }

  setListIndex(List<String> list, int index) {
    Map<String, dynamic> bodyParmas = getBodyMap();
    refreshController.bodyParmas = bodyParmas;
    loadResourceClassify();
    update(["buildSelectBtn"]);
  }

  Map<String, dynamic> getBodyMap() {
    Map<String, dynamic> bodyParmas = {};
    // if(state.index1>0) {
    //   bodyParmas["classifyName"]=state.list1[state.index1].name;
    // }
    return bodyParmas;
  }
}
