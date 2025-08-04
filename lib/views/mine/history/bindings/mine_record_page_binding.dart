import 'package:get/get.dart';
import 'package:live_app/views/mine/history/controllers/daily_rc_controller.dart';
import 'package:live_app/views/mine/history/controllers/date_girl_controller.dart';
import 'package:live_app/views/mine/history/controllers/dynamics_controller.dart';
import 'package:live_app/views/mine/history/controllers/listeners_controllder.dart';
import 'package:live_app/views/mine/history/controllers/emojis_controller.dart';

class MineRecordPageBinding extends Bindings {
  @override
  void dependencies() {
    ///每日推荐
    Get.lazyPut(
      () => DailyRcController(),
    );

    ///动态
    Get.lazyPut(
      () => DynamicsController(),
    );

    ///树洞
    Get.lazyPut(
      () => ListenersControllder(),
    );

    ///把妹三千
    Get.lazyPut(
      () => DateGirlController(),
    );

    ///表情包
    Get.lazyPut(
      () => EmojisController(),
    );
  }
}
