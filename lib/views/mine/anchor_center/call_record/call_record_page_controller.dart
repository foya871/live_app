import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/call_record_model.dart';

import '../../../../services/user_service.dart';

class CallRecordPageController extends GetxController {
  final userService = Get.find<UserService>();
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, CallRecordModel> pagingControllers =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  getHttpCallRecords({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    Api.fetchCallRecords(page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }
}
