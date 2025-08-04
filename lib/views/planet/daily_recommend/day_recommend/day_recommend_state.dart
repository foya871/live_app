import 'package:get/get.dart';

import '../../../../model/planet/dynamic_model.dart';
import '../../../../model/planet/dynamic_source_model.dart';

class DayRecommendState {
  DayRecommendState() {
    ///Initialize variables
  }

  late int dynamicId;
  ///详情
  var detail = DynamicModel().obs;
  ///是否折叠
  var isCollapse = false.obs;
  ///标题
  var title = "".obs;
  ///关联
  var sourceList = RxList<DynamicSourceModel>.empty(growable: true);



}
