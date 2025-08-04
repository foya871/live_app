import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/base_refresh/base_refresh_controller.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/model/planet/dynamic_model.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/api/api.dart';
import '../../../model/mine/fans_group_model.dart';
import '../../../model/user/user_info_model.dart';

class BuyRecordFansController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, FansGroupModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getRecordFansGroupByMine(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getRecordFansGroupByMine();
  }

  Future<IndicatorResult> getRecordFansGroupByMine({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.getRecordFansGroupByMine(
        page: page,
        pageSize: 20,
      );
      Get.log("=========+>");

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
