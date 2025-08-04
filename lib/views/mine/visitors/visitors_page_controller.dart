import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';
import 'package:live_app/model/mine/visitors_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/vip_utils.dart';

class VisitorsPageController extends GetxController {
  final userService = Get.find<UserService>();
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, AnchorInfoModel> pagingController =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    showNotCanWatch();
  }

  getVisitors({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingController.refresh();
    }
    Api.fetchVisitorRecords(page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage(response);
      }
    });
  }

  showNotCanWatch() {
    if (!VipUtils.isVip(userService.user.vipType ?? 0,
        expiredVip: userService.user.expiredVip ?? "")) {
      DialogUtils.showOpenVipDialog();
    }
  }
}
