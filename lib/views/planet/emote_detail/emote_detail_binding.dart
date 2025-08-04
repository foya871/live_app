import 'package:get/get.dart';

import 'emote_detail_logic.dart';

class EmoteDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EmoteDetailLogic());
  }
}
