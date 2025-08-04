import 'package:get/get.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/check_in/check_in_daily_benefits_model.dart';
import 'package:live_app/model/check_in/check_in_gift_model.dart';
import 'package:live_app/model/check_in/check_in_model.dart';
import 'package:live_app/services/user_service.dart';

class CheckInPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();

  var isExpanded = false.obs;
  Rx<CheckInInfoModel> checkInInfo = CheckInInfoModel().obs;
  RxList<CheckinResList> checkInResList = <CheckinResList>[].obs;
  RxList<CheckInGiftModel> currentGifts = <CheckInGiftModel>[].obs;
  RxList<CheckInDailyBenefitsModel> dailyBenefits =
      <CheckInDailyBenefitsModel>[].obs;

  @override
  void onReady() {
    getCheckInInfo();
    getDailyBenefitsData();
    super.onReady();
  }

  ///获取签到信息
  getCheckInInfo() {
    Api.getCheckInInfo().then((response) {
      if (response != null) {
        checkInInfo.value = response;
        final checkInRes = response.checkinResList ?? [];
        if (checkInRes.isNotEmpty) {
          checkInResList.clear();
          checkInResList.assignAll(checkInRes);
          for (var element in checkInRes) {
            if (element.checkinType == 1) {
              currentGifts.assignAll(element.checkInGifts ?? []);
            }
          }
        }
      }
    });
  }

  ///获取每日福利
  getDailyBenefitsData() {
    Api.getDailyBenefits().then((response) {
      if (response.isNotEmpty) {
        dailyBenefits.clear();
        dailyBenefits.assignAll(response);
      }
    });
  }

  ///获取福利奖励明细
  getDailyBenefitsReward(String id) {
    if (id.isEmpty) {
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.getDailyBenefitsPrizes(id).then((value) {
            if (value) {
              getDailyBenefitsData();
            }
          });
        });
  }

  String getGiftToString(List<CheckInGiftModel> gift) {
    if (gift.isEmpty) {
      return "";
    }
    StringBuffer sb = StringBuffer();
    for (var element in gift) {
      sb.write("${element.giftName}*${element.giftNum}\t");
    }
    return sb.toString().trim();
  }

  ///获取图片路径
  getDialogImagePath(String id) {
    switch (id) {
      case "gold":
        return AppImagePath.mine_check_in_reward_type_gold;
      case "diamond":
        return AppImagePath.mine_check_in_reward_type_diamond;
      case "privateChatNum":
        return AppImagePath.mine_check_in_reward_type_chat;
      // case "aiImgChangeFaceNum":
      //   return AppImagePath.mine_check_in_reward_type_image_change;
      // case "aiVideoChangeFaceNum":
      //   return AppImagePath.mine_check_in_reward_type_video_change;
      // case "aiImgMoveClothesNum":
      //   return AppImagePath.mine_check_in_reward_type_image_move;
      // case "aiVideoMoveClothesNum":
      //   return AppImagePath.mine_check_in_reward_type_video_move;
      // case "aiGifVideoNum":
      //   return AppImagePath.mine_check_in_reward_type_gif;
      default:
        return "";
    }
  }

  ///获取奖励用途说明
  getRewardDesc(String id) {
    switch (id) {
      case "gold":
        return "可购买资源或联系客服提现";
      case "diamond":
        return "钻石可用于购买道具、礼物等";
      case "privateChatNum":
        return "增加免费聊天次数";
      // case "aiImgChangeFaceNum":
      //   return "AI换脸图片次数";
      // case "aiVideoChangeFaceNum":
      //   return "AI换脸视频次数";
      // case "aiImgMoveClothesNum":
      //   return "AI换衣服图片次数";
      // case "aiVideoMoveClothesNum":
      //   return "AI换衣服视频次数";
      // case "aiGifVideoNum":
      //   return "AI动图视频次数";
      default:
        return "";
    }
  }
}
