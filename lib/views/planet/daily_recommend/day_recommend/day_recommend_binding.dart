import 'package:get/get.dart';

import 'day_recommend_logic.dart';

class DayRecommendBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DayRecommendLogic());
  }
}
