import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/base_refresh/base_refresh_controller.dart';
import 'package:live_app/model/comics/comics_base.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/model/fiction_base_model.dart';
import 'package:live_app/model/planet/dynamic_model.dart';
import 'package:live_app/views/mine/buy_record/buy_mine_record_page.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/api/api.dart';

/// 把妹三千
class BuyRecordDynamicController extends BaseRefreshController with BaseRefreshPageCounter {
  final PagingController<int, DynamicModel> pagingControllers =
      PagingController(firstPageKey: 1);

  final int classifyType;
  BuyRecordDynamicController(this.classifyType);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getRecordPortrayList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getRecordPortrayList();
  }

  Future<IndicatorResult> getRecordPortrayList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      // final response = await Api.getCommunityDynamicList(3, 2, page, 10);
      //
      final response = await Api.getRecordPortrayList(
        classifyType: classifyType,
        page: page,
        pageSize: 20,
        isRanking: false,
        complete: DynamicModel.fromJson,
      );
      if (response.isNotEmpty==true) {
        pagingControllers.appendPage(response, page);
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
