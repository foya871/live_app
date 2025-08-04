import 'package:get/get.dart';

import 'daily_recommend_logic.dart';

class DailyRecommendBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DailyRecommendLogic());
  }
}
