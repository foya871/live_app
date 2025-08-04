import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/mine/system_notice_model.dart';

class SystemNoticePageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, SystemNoticeModel> pagingController =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  @override
  void onInit() {
    super.onInit();
  }

  getSystemNoticeData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingController.refresh();
    }
    Api.fetchSystemNotice(page: pageIndex, pageSize: 20).then((value) {
      if (value.isNotEmpty) {
        pagingController.appendPage(value, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage([]);
      }
    });
  }

  void clearSystemNoticeData() {
    Api.clearSystemNotice().then((value) {
      if (value) {
        getSystemNoticeData(isRefresh: true);
      }
    });
  }
}
