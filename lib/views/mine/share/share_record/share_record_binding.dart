import 'package:get/get.dart';

import 'share_record_logic.dart';

class ShareRecordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ShareRecordLogic());
  }
}
