import 'package:get/get.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/utils.dart';

import '../../../components/pay/model/gold_model.dart';
import '../../../components/pay/model/vip_model.dart';
import '../../../http/api/api.dart';

class VipWalletPage2Controller extends GetxController with StateMixin<void> {
  final userService = Get.find<UserService>();

  late List<VipModel> vipList;
  late List<GoldModel> goldList;

  final tabs = ['我的VIP', '充值金币'];
  late final int initTabIndex;

  Future<void> fetchCards() async {
    change(null, status: RxStatus.loading());
    final resp = await Api.getVipGoldCards();
    if (resp == null) {
      change(null, status: RxStatus.error());
      return;
    }
    vipList = resp.vipCardList ?? [];
    goldList = resp.goldVipList ?? [];
    change(null, status: RxStatus.success());
  }

  @override
  void onInit() {
    userService.updateAll();
    super.onInit();

    initTabIndex = Utils.asType<int>(Get.arguments?['tabInitIndex']) ?? 0;
    fetchCards();
  }
}
