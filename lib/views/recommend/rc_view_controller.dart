/*
 * @Author: wdz
 * @Date: 2025-05-29 21:13:02
 * @LastEditTime: 2025-06-06 17:34:48
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /live_app/lib/views/recommend/rc_view_controller.dart
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';

import '../../http/api/api.dart';
import '../../model/anchor/sex_type_model.dart';

class RcViewController extends GetxController with StateMixin {
  RxList<SexTypeModel> types = <SexTypeModel>[].obs;
  EasyRefreshController refreshController = EasyRefreshController();

  RxInt selectedIndex = 1.obs;

  List<Map<String, dynamic>> filterBtns = [
    {'index': 1, 'title': '在线'},
    {'index': 0, 'title': '全部'},
  ];

  // void _fetchHotList() async {
  //   final resp = await Api.fetchHotAnchors(type: 2);
  //   if (resp.isNotEmpty) {
  //     hotList.value = resp;
  //   }
  // }

  void selectBtn(int index) {
    if (selectedIndex.value != index) {
      selectedIndex.value = index;
      update();
      pageController.refresh();
    }
  }

  void _fetchSexTypes() async {
    final resp = await Api.fetchSexType();
    if (resp.isNotEmpty) {
      types.value = resp;
    }
  }

  final _pageSize = 30;
  @override
  void onInit() {
    change(null, status: RxStatus.loading());
    // _fetchHotList();
    _fetchSexTypes();
    pageController.addPageRequestListener((page) {
      _loadData(page);
    });
    change(null, status: RxStatus.success());

    super.onInit();
  }

  PagingController<int, AnchorInfoModel> pageController =
      PagingController<int, AnchorInfoModel>(firstPageKey: 1);
  bool requesting = false;

  void _loadData(int pageKey) async {
    if (requesting) return;
    requesting = true;

    final result = await Api.fetchAllHostByType(
        loadType: selectedIndex.value, page: pageKey, pageSize: 30);
    requesting = false;
    if (result != null) {
      final isLastPage = result.length < _pageSize;
      if (isLastPage) {
        pageController.appendLastPage(result);
      } else {
        final nextPageKey = pageKey + 1;
        pageController.appendPage(result, nextPageKey as int?);
      }
      update();
    }
  }
}
