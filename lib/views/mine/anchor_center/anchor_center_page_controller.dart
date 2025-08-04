import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/services/user_service.dart';
import 'package:tuple/tuple.dart';

import '../../../routes/routes.dart';

class AnchorCenterPageController extends GetxController {
  final userService = Get.find<UserService>();
  Rx<AnchorInfoModel> anchorInfo = AnchorInfoModel().obs;
  var coverImg = AppImagePath.mine_anchor_head_bg.obs;
  var onlineStats = 1.obs;
  RxList<Tuple3<String, String, String>> list =
      <Tuple3<String, String, String>>[].obs;

  List<String> listBg = [
    AppImagePath.mine_anchor_item_bg_single,
    AppImagePath.mine_anchor_item_bg_multi,
    AppImagePath.mine_anchor_item_bg_multi,
    AppImagePath.mine_anchor_item_bg_single,
    AppImagePath.mine_anchor_item_bg_single,
    AppImagePath.mine_anchor_item_bg_multi,
    AppImagePath.mine_anchor_item_bg_multi,
    AppImagePath.mine_anchor_item_bg_single,
  ];

  List<String> listTile = [
    "1v1开播设置",
    "我的礼物墙",
    "创建粉丝团",
    "我的粉丝团",
    "1v1开播记录",
    "收益记录",
    "我的主页",
    "编辑消息组",
  ];

  List<String> listDesc = [
    "设置收费模式及价格",
    "点亮礼物墙领额外奖励",
    "维护粉丝和增加收入",
    "持续与粉丝互动维护粉丝",
    "开播0次",
    "今日收益:11809.22\n累计收益:11809.22",
    "更新主页/资料提升粉丝",
    "自动发送消息，撩骚用户",
  ];

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  @override
  void onReady() {
    super.onReady();
    getHttpData();
    getIncomeStatistics();
  }

  initData() {
    for (int i = 0; i < listTile.length; i++) {
      if (listTile[i] == "收益记录") {
        list.add(Tuple3(listBg[i], listTile[i], '今日收益:0\n累计收益:0'));
        continue;
      }
      list.add(Tuple3(listBg[i], listTile[i], listDesc[i]));
    }
  }

  getHttpData() {
    if (userService.isBlogger) {
      Api.fetchAnchorInfo().then((response) {
        if (response != null) {
          anchorInfo.value = response;
          coverImg.value =
              anchorInfo.value.coverImg ?? AppImagePath.mine_anchor_head_bg;
          onlineStats.value = response.onlineStats ?? 1;
          if (anchorInfo.value.hasFansGroup == true) {
            list[2] = const Tuple3(
                AppImagePath.mine_anchor_item_bg_multi, "编辑粉丝团", "维护粉丝和增加收入");
          }
        }
      });
    }
  }

  ///获取收益统计
  getIncomeStatistics() {
    Api.fetchIncomeStatistics().then((response) {
      if (response != null) {
        list[5] = Tuple3(
          listBg[5],
          listTile[5],
          '今日收益:${response.todayIncome ?? 0}\n累计收益:${response.totalIncome ?? 0}',
        );
      }
    });
  }

  onclick(String title) {
    if (title == '立即加入') {
      Get.toNamed(Routes.anchorApply);
      return;
    }
    if (userService.isBlogger) {
      switch (title) {
        case "1v1开播设置":
          Get.toNamed(Routes.anchorStartLive, arguments: anchorInfo.value);
          break;
        case "我的礼物墙":
          Get.toNamed(Routes.anchorGiftWall);
          break;
        case "创建粉丝团":
        case "编辑粉丝团":
          if (anchorInfo.value.hasFansGroup != null) {
            Get.toNamed(
              Routes.anchorCreateFanGroup,
              arguments: anchorInfo.value.hasFansGroup,
            );
          }

          break;
        case "我的粉丝团":
          Get.toChatGroupMessage(userService.user.tencentGroupId ?? "");
          break;
        case "1v1开播记录":
          Get.toNamed(Routes.anchorCallHistory);
          break;
        case "收益记录":
          Get.toNamed(Routes.anchorIncomeRecord);
          break;
        case "我的主页":
          Get.toMyHome();
          break;
        case "编辑消息组":
          Get.toNamed(Routes.anchorMessageGroup);
          break;
      }
    } else {
      showToast('请先申请主播');
      return;
    }
  }

  /// 上线下线
  toggleOnline() {
    if (onlineStats.value == 3) {
      showToast('正在通话中，无法下线');
      return;
    }
    Api.changeAnchorStatus(status: onlineStats.value == 1 ? true : false)
        .then((value) {
      if (value) {
        onlineStats.value = onlineStats.value == 1 ? 2 : 1;
        getHttpData();
      }
    });
  }
}
