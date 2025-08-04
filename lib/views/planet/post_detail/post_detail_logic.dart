import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/loading_dialog.dart';
import 'package:live_app/utils/utils.dart';

import '../../../http/api/api.dart';
import '../../../model/advertisements/ad_resp_model.dart';
import '../../../model/planet/dynamic_model.dart';
import '../../../utils/enum.dart';
import '../../../utils/initAdvertisementInfo.dart';

class PostDetailLogic extends GetxController {
  var ads = <AdvertisementInfos>[].obs;
  late final List<int>? ids;
  final Rx<int?> proviousId = Rx(null);
  final Rx<int?> nextId = Rx(null);
  DynamicModel? detail;
  late int dynamicId;
  final showNext = false.obs;

  @override
  void onInit() {
    ads.value = initSequenceAdvertisementInfo(AdPlaceNameEnum.MULTIPLE_ICONS);
    dynamicId = Get.arguments["dynamicId"];
    ids = Get.arguments["ids"];
    getNextIdAndProviousId();
    getDynamicDetail();
    super.onInit();
  }

  ///购买
  void purAction() async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.buyDynamic(dynamicId: detail?.dynamicId ?? 0);
        });
    if (result) {
      showToast("购买成功！");
      getDynamicDetail();
    }
  }

  List<String> imgs = [];

  void getDynamicDetail() {
    Api.getDynamicDetail(dynamicId).then((result) {
      detail = result ?? DynamicModel();
      showNext.value = detail?.classifyType == 3;
      if (detail?.contents?.isNotEmpty == true) {
        final items = detail!.contents!.where((e) => e.isPic).toList();
        List<String> arr = [];
        for (var i = 0; i < items.length; i++) {
          arr.addAll(items[i].images ?? []);
        }
        imgs = arr;
      }
      update();
    });
  }

  void dynamicLike(BuildContext context) async {
    if (isEmpty(detail?.dynamicId)) return;
    showCustomDialog(context, "操作中...");
    await Api.communityPraise(
            dynamicId: dynamicId, isLike: detail?.like == true)
        .then((result) {
      detail?.like = !(detail?.like ?? false);
      if (detail?.like == true) {
        // true, 关注， false 取消关注
        detail?.fakeLikes = detail?.fakeLikes ?? 0 + 1;
      } else {
        detail?.fakeLikes = detail?.fakeLikes ?? 0 - 1;
      }
      update();
    });
    closeDialog(context);
  }

  int? getCurrentIndex() {
    // 处理空列表或无效输入
    if (ids == null || ids!.isEmpty || !ids!.contains(dynamicId)) {
      return null;
    }

    return ids!.indexOf(dynamicId);
  }

  getNextIdAndProviousId() {
    final currentIndex = getCurrentIndex();
    if (currentIndex == null) {
      nextId.value = null;
      return;
    }

    final nextIndex = currentIndex + 1;
    nextId.value = (nextIndex < ids!.length) ? ids![nextIndex] : null;

    final proviouIndex = currentIndex - 1;
    proviousId.value = (proviouIndex < ids!.length && proviouIndex >= 0)
        ? ids![proviouIndex]
        : null;
  }

  void toNext() {
    if (nextId.value == null || nextId.value == 0) {
      showToast("没有下一篇了");
      return;
    }
    Get.toPostDetail(nextId.value!, ids!);
  }

  void toProvious() {
    if (proviousId.value == null || proviousId.value == 0) {
      showToast("没有上一篇了");
      return;
    }
    Get.toPostDetail(proviousId.value!, ids!);
  }

  void dynamicWatch(DynamicModel detail) async {
    if (detail.canWatch != true) {
      if (detail.dynamicMark == 1) {
        //vip
        DialogUtils.showOpenVipDialog();
      } else if (detail.dynamicMark == 2) {
        //付费
        final gold = Get.find<UserService>().assets.gold ?? 0;
        final p = (detail.price ?? 0);
        if (gold < p || gold == 0) {
          DialogUtils.showGoldNotEnoughDialog();
          return;
        }
        purAction();
      }
    }
  }

  void pay(DynamicModel detail) async {
    final ok = Get.find<UserService>().checkGold(detail.price!);
    if (!ok) {
      showAlertDialog(Get.context!,
          title: '余额不足,完整版视频需要${detail.price}金币才能解锁查看',
          rightText: "去充值",
          onRightButton: () => Get.toWallet());
      return;
    }
    if (ok) {
      final resp = await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            return await Api.buyDynamic(dynamicId: detail.dynamicId ?? 0);
          });
      if (resp) {
        getDynamicDetail();
        showToast("购买成功");
      }
    }
  }
}
