import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:live_app/components/planet/recharge_wallet_dialog.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/extension.dart';

import '../components/planet/fans_join_dialog.dart';
import '../components/planet/open_vip_dialog.dart';
import '../components/planet/planet_filter_dialog.dart';
import '../components/planet/post_comment_dialog.dart';

class DialogUtils {
  static Future<PlanetFilterResult?> showPlanetFilterBottomSheet() {
    return Get.bottomSheet(PlanetFilterDialog());
  }

  ///VIP弹框
  static Future<bool?> showOpenVipDialog() {
    return Get.dialog(const OpenVipDialog(), barrierDismissible: true);
  }

  ///金币不足谈框
  static Future<bool?> showGoldNotEnoughDialog() {
    return Get.bottomSheet(RechargeWalletDialog(), isScrollControlled: true);
  }

  ///评论弹窗
  static Future<void> showPostCommentDialog(int dynamicId) {
    return Get.bottomSheet(PostCommentDialog(dynamicId),
        isScrollControlled: true);
  }

  ///加入粉丝团
  static Future<bool?> showFansJoinDialog(int userId) {
    return Get.bottomSheet(FansJoinDialog(userId), isScrollControlled: true);
  }
}
