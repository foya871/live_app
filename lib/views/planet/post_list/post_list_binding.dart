import 'package:get/get.dart';

import 'post_list_logic.dart';

class PostListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostListLogic());
  }
}
