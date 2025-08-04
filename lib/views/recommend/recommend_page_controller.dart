import 'package:get/get.dart';

import '../../components/easy_animate_expandable_button.dart';

class RecommendPageController extends GetxController
    with GetTickerProviderStateMixin {
  // List<String> tabs = ['推荐', '排行'];

  // late TabController tabController =
  //     TabController(length: tabs.length, vsync: this);
  final aiButtonController = EasyAnimateExpandableButtonController();

  @override
  void onInit() {
    // _bindControllers();
    super.onInit();
  }

  // void _bindControllers() {
  //   Get.lazyPut<RcViewController>(() => RcViewController());
  // Get.lazyPut<RankViewController>(() => RankViewController());
  // }

  @override
  void onClose() {
    // tabController.dispose();
    super.onClose();
  }
}
