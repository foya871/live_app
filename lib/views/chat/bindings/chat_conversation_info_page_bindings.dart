import 'package:get/get.dart';

import '../controllers/chat_conversation_info_page_controller.dart';

class ChatConversationInfoPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatConversationInfoPageController());
  }
}
