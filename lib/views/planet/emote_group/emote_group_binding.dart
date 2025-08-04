import 'package:get/get.dart';

import 'emote_group_logic.dart';

class EmoteGroupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EmoteGroupLogic());
  }
}
