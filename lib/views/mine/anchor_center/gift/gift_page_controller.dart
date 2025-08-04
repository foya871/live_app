import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/gift_wall_model.dart';
import 'package:live_app/services/user_service.dart';

class GiftPageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, GiftWallModel> pagingControllers =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;
  late final int? userId;

  @override
  void onInit() {
    userId = Get.arguments ?? Get.find<UserService>().user.userId;
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getHttpData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    Api.fetchGiftWalls(userId: userId ?? 0, page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }
}
