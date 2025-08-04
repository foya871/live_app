import 'dart:async';

import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../model/planet/random_blogger_model.dart';
import 'pairing_state.dart';

class PairingLogic extends GetxController {
  final PairingState state = PairingState();
  Timer? timer;
  @override
  void onInit() {
    state.filter = Get.arguments;

    matchBlogger();
    super.onInit();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }

  void matchBlogger() {
    Api.matchBlogger(interestType: state.filter?.getInterestType(),showFace: state.filter?.isShowFace()).then((result){
      // state.isPairing.value = false;
      ///防止太快匹配到主播,导致动画闪现,影响用户体验
      timer = Timer(const Duration(seconds: 3), () {
        state.blogger.value = result ?? RandoBloggerModel();
      });
    });
  }

}
