import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../model/chat/chat_models.dart';
import '../../../utils/utils.dart';

class ChatRedEnvelopeDetailPageController extends GetxController
    with StateMixin<void> {
  late RedEnvelopeModel model;

  // id model 不同为时空
  Future fetchInfo({String? reId, RedEnvelopeModel? model}) async {
    change(null, status: RxStatus.loading());
    if (model != null) {
      this.model = model;
    } else if (reId != null) {
      final resp = await Api.getChatRedEnvelopeDetail(reId);
      if (resp == null) {
        change(null, status: RxStatus.error());
        return;
      }
      this.model = resp;
    } else {
      change(null, status: RxStatus.error());
      return;
    }
    change(null, status: RxStatus.success());
  }

  @override
  void onInit() {
    final reId = Utils.asType<String>(Get.arguments?['reId']);
    final model = Utils.asType<RedEnvelopeModel>(Get.arguments?['model']);
    fetchInfo(reId: reId, model: model);
    super.onInit();
  }
}
