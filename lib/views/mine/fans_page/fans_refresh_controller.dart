import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/base_refresh/base_refresh_controller.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/attion_friend_bean.dart';
import 'package:live_app/model/intension_map_base_model.dart';
import 'package:live_app/views/mine/fans_page/fans_page_controller.dart';

import '../../../components/base_refresh/base_refresh_page_counter.dart';

class FansRefreshController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, AttionFriendBean> pagingControllers =
      PagingController(firstPageKey: 1);
  Map<String, dynamic> bodyParmas = {};
  var domain = "";

  var classifyTitle = "";

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getShortVideos(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getShortVideos();
  }

  Future<IndicatorResult> getShortVideos({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      var response =
          await Api.getAttentionList(bodyParmas, page: page, pageSize: 20) ??
              [];
      final FansPageController controller = Get.find();
      controller.fansCount.value = response.length;
      if (GetUtils.isBlank(response) == false) {
        pagingControllers.appendPage(response ?? [], page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
