import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/base_refresh/base_refresh_controller.dart';
import '../../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../../http/api/api.dart';
import '../../../../model/planet/dynamic_source_model.dart';
import '../../../../utils/utils.dart';

// 我的喜欢-每日推荐
class MyLikeDailyRcController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, DynamicSourceModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await fetchDailyRcList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await fetchDailyRcList();
  }

  Future<IndicatorResult> fetchDailyRcList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.fetchMyLikeList<DynamicSourceModel>(
        page: page,
        pageSize: 20,
        classifyType: 4,
        complete: DynamicSourceModel.fromJson,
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

  void sourceLike(DynamicSourceModel item){
    if(isEmpty(item.dynamicId)) return;
    Api.communityPraise(dynamicId: item.dynamicId ?? 0, isLike: item.like == true).then((result){
      item.like = item.like == false;
      fetchDailyRcList(isRefresh: true);
    });
  }


}
