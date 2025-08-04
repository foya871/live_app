import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/video_base_model.dart';
import 'package:live_app/utils/ad_utils.dart';
import 'package:live_app/utils/enum.dart';

class TagVideoPageController extends GetxController {
  var tag = ''.obs;
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, VideoBaseModel> pagingControllers =
      PagingController(firstPageKey: 1);

  int pageIndex = 1;
  int interval = 0;
  @override
  void onInit() {
    tag.value = Get.arguments ?? '';
    super.onInit();
    interval = AdUtils.interval(AdPlaceNameEnum.PLAY_PAGE);
  }

  getHttpData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    Api.fetchTagVideos(tag.value, page: pageIndex ).then(
      (response) {
        if (response.isNotEmpty) {
          pagingControllers.appendPage(response, pageIndex);
          pageIndex++;
        } else {
          pagingControllers.appendLastPage(response);
        }
      },
    );
  }
}
