
import 'package:get/get.dart';

import 'buy_record_dynamic_controller.dart';
import 'buy_record_fans_controller.dart';
import 'buy_record_video_controller.dart';

class BuyRecordLogic extends GetxController {

  var fstController = BuyRecordFansController();
  var spController = BuyRecordVideoController();
  var xzController = BuyRecordDynamicController(5);
  var bmsqController = BuyRecordDynamicController(3);
  var mhController = BuyRecordDynamicController(6);
  var xsController = BuyRecordDynamicController(8);
  var yxController = BuyRecordDynamicController(7);

  @override
  void onClose() {
    super.onClose();
  }

}