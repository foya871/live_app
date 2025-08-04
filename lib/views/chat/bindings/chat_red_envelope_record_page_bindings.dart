import 'package:get/get.dart';

import '../controllers/chat_red_envelope_record_page_controller.dart';

class ChatRedEnvelopeRecordPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatRedEnvelopeRecordPageController());
  }
}
