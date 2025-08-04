import 'package:get/get.dart';
import 'package:live_app/views/mine/buy_record/buy_record_logic.dart';


class BuyRecordPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BuyRecordLogic());
    // Get.lazyPut(
    //   () => BuyRecordCommunityController(),
    // );
    // Get.lazyPut(
    //   () => BuyRecordComicsController(),
    // );
    // Get.lazyPut(
    //   () => BuyRecordFictionController(),
    // );
    // Get.lazyPut(
    //   () => BuyRecordPictureController(),
    // );

    // Get.lazyPut(
    //   () => BuyRecordConnotationController(),
    // );
    // Get.lazyPut(
    //   () => BuyRecordVideoController(videoMark: 2),
    //   tag: "2",
    // );
    // Get.lazyPut(
    //   () => BuyRecordVideoController(videoMark: 3),
    //   tag: "3",
    // );
    // Get.lazyPut(
    //   () => BuyRecordProductController(),
    // );
    // Get.lazyPut(
    //   () => BuyRecordGameController(),
    // );
  }
}
