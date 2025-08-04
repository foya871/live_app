import 'package:get/get.dart';

import 'user_home_logic.dart';

class UserHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserHomeLogic());
  }
}
