import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/mine/record_model.dart';

import '../../../services/user_service.dart';

class BuyRecordPageController extends GetxController {
  final userService = Get.find<UserService>();
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, RecordModel> pagingControllers =
      PagingController(firstPageKey: 1);

  int pageIndex = 1;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getHttpDatas({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    Api.geUserflowRecordList(page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }

  getPayType(int type) {
    switch (type) {
      case 0:
        return '余额';
      case 1:
        return '支付宝';
      case 2:
        return '微信';
      case 3:
        return '云闪付';
      default:
        return '';
    }
  }
}
