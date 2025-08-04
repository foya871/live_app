import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/base_refresh/base_refresh_controller.dart';
import 'package:live_app/model/planet/dynamic_model.dart';

import '../../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../../http/api/api.dart';

/// 把妹三千
class MyLikeDateGirlController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, DynamicModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getRecordPortrayListByMine(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getRecordPortrayListByMine();
  }

  Future<IndicatorResult> getRecordPortrayListByMine(
      {bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.fetchMyLikeList<DynamicModel>(
        page: page,
        pageSize: 20,
        classifyType: 3,
        complete: DynamicModel.fromJson,
      );
      if (response?.isNotEmpty == true) {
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
