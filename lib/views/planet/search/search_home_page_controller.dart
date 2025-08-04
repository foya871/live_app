import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/anchor_hot_rank_model.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/utils/logger.dart';
import 'package:tuple/tuple.dart';

import 'common/search_history_state.dart';

class SearchHomePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var searchHistoryState = SearchHistoryState();
  TextEditingController searchController = TextEditingController();

  /// 搜索内容
  var searchContent = ''.obs;
  var showAllHistory = false.obs; //是否显示全部

  /// 热门主播
  RxList<AnchorHotRankModel> popularAnchor = <AnchorHotRankModel>[].obs;

  ///购买排行榜
  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;
  List<Tuple2<String, int>> tabs = const [
    Tuple2('动态', 1),
    // Tuple2('把妹三千', 3),
  ];
  Map<int, PagingController<int, CommunityModel>> pagingControllerDynamics = {};
  Map<int, int> pageIndex = {1: 1, 3: 1};

  @override
  void onInit() {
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

    ///获取搜索历史
    searchHistoryState.getSearchHistory();

    ///获取热门主播
    getPopularAnchors();

    ///获取购买排行榜
    getBuyRank(isRefresh: true, tabIndex: 1);
    getBuyRank(isRefresh: true, tabIndex: 3);
  }

  ///获取热门主播
  getPopularAnchors() {
    Api.fetchHotAnchors(type: 2).then((value) {
      popularAnchor.value = value;
    });
  }

  ///获取购买排行榜
  getBuyRank({required bool isRefresh, required int tabIndex}) {
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingControllerDynamics[tabIndex]?.refresh();
    }
    Api.getRecordPortrayList(
      page: pageIndex[tabIndex]!,
      pageSize: 20,
      isRanking: true,
      classifyType: tabIndex,
      complete: CommunityModel.fromJson,
    ).then((response) {
      if (response.isNotEmpty) {
        pagingControllerDynamics[tabIndex]
            ?.appendPage(response, pageIndex[tabIndex]!);
        pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
      } else {
        pagingControllerDynamics[tabIndex]?.appendLastPage([]);
      }
    });
  }
}
