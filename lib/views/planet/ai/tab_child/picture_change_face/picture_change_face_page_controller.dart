import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/ai/ai_models.dart';
import 'package:live_app/services/user_service.dart';
import 'package:tuple/tuple.dart';

class PictureChangeFacePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();
  late TabController tabController;
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, AiStencilModel> pagingControllerMostUse =
      PagingController(firstPageKey: 1);
  final PagingController<int, AiStencilModel> pagingControllerNewUpload =
      PagingController(firstPageKey: 1);
  var tabIndex = 0.obs;
  int pageIndexMostUse = 1;
  int pageIndexNewUpload = 1;
  List<Tuple2<String, int>> tabs = const [Tuple2('最多使用', 0), Tuple2('最新上传', 1)];

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    fetchStencil(isRefresh: true, index: 0);
    fetchStencil(isRefresh: true, index: 1);
  }

  ///获取模版
  fetchStencil({required bool isRefresh, required int index}) async {
    if (isRefresh) {
      if (index == 0) {
        pageIndexMostUse = 1;
        pagingControllerMostUse.refresh();
      } else {
        pageIndexNewUpload = 1;
        pagingControllerNewUpload.refresh();
      }
    }
    final pageIndex = index == 0 ? pageIndexMostUse : pageIndexNewUpload;
    Api.fetchAiFaceStencil(type: 2, sortNum: index + 1, page: pageIndex)
        .then((response) {
      if (response.isNotEmpty) {
        if (index == 0) {
          pagingControllerMostUse.appendPage(response, pageIndex + 1);
          pageIndexMostUse++;
        } else {
          pagingControllerNewUpload.appendPage(response, pageIndex + 1);
          pageIndexNewUpload++;
        }
      } else {
        if (index == 0) {
          pagingControllerMostUse.appendLastPage([]);
        } else {
          pagingControllerNewUpload.appendLastPage([]);
        }
      }
    });
  }

  @override
  void onClose() {
    refreshController.dispose();
    tabController.dispose();
    super.onClose();
  }
}
