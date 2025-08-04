import 'package:get/get.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_dynamics_controller.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_daily_rc_controller.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_listeners_controllder.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_date_girl_controller.dart';

import '../controllers/my_like_video_controller.dart';

class MyLikePageBinding extends Bindings {
  @override
  void dependencies() {
    ///每日推荐
    Get.lazyPut(
      () => MyLikeDailyRcController(),
    );
    ///视频
    Get.lazyPut(
      () => MyLikeVideoController(),
    );

    ///动态
    Get.lazyPut(
      () => MyLikeDynamicsController(),
    );

    ///树洞
    Get.lazyPut(
      () => MyLikeListenersControllder(),
    );

    ///把妹三千
    Get.lazyPut(
      () => MyLikeDateGirlController(),
    );
  }
}
