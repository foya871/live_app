import 'package:get/get.dart';
import 'package:live_app/utils/utils.dart';

import '../../../../http/api/api.dart';
import '../../../../model/planet/dynamic_model.dart';
import '../../../../model/planet/dynamic_source_model.dart';
import 'day_recommend_state.dart';

class DayRecommendLogic extends GetxController {
  final DayRecommendState state = DayRecommendState();

  @override
  void onInit() {
    state.dynamicId = Get.arguments;
    loadData();
    super.onInit();
  }

  void loadData() {
    Api.getDynamicDetail(state.dynamicId).then((result){
      state.title.value = Utils.dateFmt(result?.checkAt ?? '');

      state.detail.value = result ?? DynamicModel();
      state.detail.refresh();
    });
    Api.getDynamicSourceList(state.dynamicId).then((result){
      state.sourceList.assignAll(result ?? []);
    });
  }

  void dynamicLike(){
    if(isEmpty(state.detail.value.dynamicId)) return;
    Api.communityPraise(dynamicId: state.dynamicId, isLike: state.detail.value.like == true).then((result){
      state.detail.value.like = state.detail.value.like == false;
      state.detail.refresh();
    });
  }

  void sourceLike(DynamicSourceModel item){
    if(isEmpty(item.dynamicId)) return;
    Api.communityPraise(dynamicId: item.dynamicId ?? 0, isLike: item.like == true).then((result){
      item.like = item.like == false;
      state.sourceList.refresh();
    });
  }


}
