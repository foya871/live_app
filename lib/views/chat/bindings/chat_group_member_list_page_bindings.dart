import 'package:get/get.dart';

import '../controllers/chat_group_member_list_page_controller.dart';

class ChatGroupMemberListPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatGroupMemberListPageController());
  }
}
