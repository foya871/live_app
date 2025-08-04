import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/model/search/search_user_model.dart';
import 'package:live_app/utils/logger.dart';
import 'package:tuple/tuple.dart';

import 'common/search_history_state.dart';

class SearchResultPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var searchHistoryState = SearchHistoryState();
  TextEditingController searchController = TextEditingController();
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, SearchUserModel> pagingControllerAnchors =
      PagingController(firstPageKey: 1);
  Map<int, PagingController<int, CommunityModel>> pagingControllerDynamics = {};

  /// 搜索内容
  var searchContent = ''.obs;
  late TabController tabController;
  Map<int, int> pageIndex = {
    0: 1,
    1: 1,
    2: 1,
    // 3: 1,
    // 5: 1,
    // 6: 1,
    // 7: 1,
    // 8: 1,
  };

  /// [classifyType] 分类类型  如果是主播则不传  如果不是主播需要传2+classifyType
  List<Tuple2<String, int>> tabs = const [
    Tuple2('主播', 0),
    Tuple2('动态', 1),
    Tuple2('视频', 2),
    // Tuple2('把妹三千', 3),
    // Tuple2('游戏', 7),
    // Tuple2('小说', 8),
    // Tuple2('写真', 5),
    // Tuple2('漫画', 6),
  ];

  @override
  void onInit() {
    searchContent.value = Get.arguments;
    searchController.text = searchContent.value;
    tabController = TabController(length: tabs.length, vsync: this);
    for (var i = 0; i < tabs.length; i++) {
      final tabIndex = tabs[i].item2;
      pagingControllerDynamics[tabIndex] = PagingController(firstPageKey: 1);
    }
    super.onInit();
    searchController.addListener(() {
      searchContent.value = searchController.text;
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  ///开始搜索
  startSearch({required bool isRefresh, required int tabIndex}) {
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      if (tabIndex == 0) {
        pagingControllerAnchors.refresh();
      } else {
        pagingControllerDynamics[tabIndex]?.refresh();
      }
    }

    Api.getSearch(
            searchWord: searchContent.value,
            searchType: tabIndex == 0 ? 3 : 2,
            classifyType: tabIndex,
            page: pageIndex[tabIndex]!)
        .then((response) {
      if (response != null) {
        if (tabIndex == 0) {
          //主播
          final anchorList = response.userList ?? [];
          if (anchorList.isNotEmpty) {
            pagingControllerAnchors.appendPage(
                anchorList, pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllerAnchors.appendLastPage([]);
          }
        } else {
          //其他
          final dynamics = response.dynamicList ?? [];
          if (dynamics.isNotEmpty) {
            pagingControllerDynamics[tabIndex]!
                .appendPage(dynamics, pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllerDynamics[tabIndex]!.appendLastPage([]);
          }
        }
      }
    });
  }
}
