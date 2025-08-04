import 'package:get/get.dart';
import 'package:live_app/components/pay/model/gold_model.dart';
import 'package:live_app/components/pay/model/vip_model.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';

import '../../../components/pay/model/recharge_type_model.dart';
import '../../../services/user_service.dart';
import '../../../utils/logger.dart';

class VipWalletPageController extends GetxController {
  final userService = Get.find<UserService>();

  var tabIndex = 0.obs;

  RxList<VipModel> vipList = <VipModel>[].obs;
  RxList<GoldModel> goldList = <GoldModel>[].obs;
  Rx<VipModel> currentVipCard = VipModel().obs;
  Rx<GoldModel> currentGoldCard = GoldModel().obs;

  ///支付用的
  var mCurrentVipPayType = RechargeTypeModel.empty();
  var mCurrentGoldPayType = RechargeTypeModel.empty();

  @override
  void onInit() {
    tabIndex.value = Get.arguments['tabInitIndex'] ?? 0;
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    userService.updateAPIAssetsInfo();
    _getVipCards();
  }

  _getVipCards() async {
    try {
      Api.getVipGoldCards().then((response) {
        if (response != null) {
          vipList.assignAll(response.vipCardList ?? []);
          goldList.assignAll(response.goldVipList ?? []);
          currentVipCard.value = vipList.first;
          currentGoldCard.value = goldList.first;
        }
      });
    } catch (e) {
      logger.e(e);
    }
  }

  getVipTypeBg(int type) {
    switch (type) {
      case 1:
        return AppImagePath.mine_vip_card_type_week;
      case 2:
        return AppImagePath.mine_vip_card_type_week;
      case 4:
        return AppImagePath.mine_vip_card_type_month;
      case 6:
        return AppImagePath.mine_vip_card_type_season;
      case 9:
        return AppImagePath.mine_vip_card_type_year;
      default:
        return AppImagePath.mine_vip_card_type_week;
    }
  }

  getVipTypeDescBg(int type) {
    switch (type) {
      case 1:
        return AppImagePath.mine_vip_desc_week;
      case 2:
        return AppImagePath.mine_vip_desc_week;
      case 4:
        return AppImagePath.mine_vip_desc_month;
      case 6:
        return AppImagePath.mine_vip_desc_season;
      case 9:
        return AppImagePath.mine_vip_desc_year;
      default:
        return AppImagePath.mine_vip_desc_week;
    }
  }

  ///计算多少钱一天
  double getVipTypePrice(int type) {
    switch (type) {
      case 1:
        return (currentVipCard.value.disPrice ?? 0) / 7;
      case 2:
        return (currentVipCard.value.disPrice ?? 0) / 7;
      case 4:
        return (currentVipCard.value.disPrice ?? 0) / 30;
      case 6:
        return (currentVipCard.value.disPrice ?? 0) / 90;
      case 9:
        return (currentVipCard.value.disPrice ?? 0) / 365;
      default:
        return (currentVipCard.value.disPrice ?? 0) / 7;
    }
  }
}
