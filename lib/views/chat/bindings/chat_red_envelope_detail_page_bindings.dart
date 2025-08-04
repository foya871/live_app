import 'package:get/get.dart';

import '../controllers/chat_red_envelope_detail_page_controller.dart';

class ChatRedEnvelopeDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatRedEnvelopeDetailPageController());
  }
}
