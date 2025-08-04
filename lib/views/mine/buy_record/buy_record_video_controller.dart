import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/base_refresh/base_refresh_controller.dart';
import 'package:live_app/services/user_service.dart';
import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/api/api.dart';
import 'package:get/get.dart';
import '../../../model/video_base_model.dart';


/// 视频
class BuyRecordVideoController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, VideoBaseModel> pagingControllers =
      PagingController(firstPageKey: 1);
  var user = Get.find<UserService>();
  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getBuyedVideoList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getBuyedVideoList();
  }

  Future<IndicatorResult> getBuyedVideoList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.fetchBuyedVideoList(
        page: page,
        pageSize: 20,
        userId: user.user.userId ?? 0,
      );
      if (response?.isNotEmpty==true) {
        pagingControllers.appendPage(response!, page);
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
