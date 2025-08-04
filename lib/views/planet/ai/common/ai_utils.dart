import 'dart:io';
import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/http/api_code.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/logger.dart';
import 'package:tuple/tuple.dart';

import 'ai_cost_gold_confirm_dialog.dart';
import 'ai_enum.dart';

class AiUtils {
  AiUtils._();

  ///开始制作换脸
  ///[isVideo] 是否是视频
  ///[costGold] 消耗的金币
  ///[imageBytes] 图片的字节流
  static void makeChangeFace({
    required AiType aiType,
    required String stencilId,
    required double costGold,
    required Uint8List imageBytes,
    File? file,
  }) {
    final userService = Get.find<UserService>();
    // [item1] 免费的次数
    // [item2] 标题
    // [item3] 上传的类型 1-图片去衣 2-图片换脸 3-视频换脸
    final Tuple3<int, String, int> data = _getAiData(aiType);
    //获取消耗的类型
    AiCostType costType = _checkAiType(
      freeAiNum: data.item1,
      costGold: costGold,
      userGold: userService.assets.gold ?? 0,
    );
    if (costType == AiCostType.fail) {
      showAlertDialog(
        Get.context!,
        title: "金币余额不足",
        message: "金币余额:${(userService.assets.gold ?? 0)}",
        rightText: "立即充值",
        onRightButton: () => Get.toWallet(),
      );
    } else if (costType == AiCostType.gold) {
      AiCostGoldConfirmDialog.show(
        costGold,
        data.item2,
        onConfirm: () =>
            _onMakeConfirm(data.item3, stencilId, imageBytes, file: file),
      ).show();
    } else {
      _onMakeConfirm(data.item3, stencilId, imageBytes, file: file);
    }
  }

  ///根据Ai类型获取相应的数据
  ///[aiType] Ai类型
  ///返回[Tuple]类型,可以后期扩展
  ///[item1] 免费的次数
  ///[item2] 标题
  ///[item3] 上传的类型 1-图片去衣 2-图片换脸 3-视频换脸
  static _getAiData(AiType aiType) {
    final userService = Get.find<UserService>();
    switch (aiType) {
      case AiType.changeFacePicture:
        return Tuple3(userService.user.aiImgChangeFaceNum ?? 0, "图片换脸", 2);
      case AiType.changeFaceVideo:
        return Tuple3(userService.user.aiVideoChangeFaceNum ?? 0, "视频换脸", 3);
      case AiType.changeFaceCustom:
        return Tuple3(userService.user.aiNum ?? 0, "自定义换脸", 4);
      case AiType.clothesPicture:
        return Tuple3(userService.user.aiImgMoveClothesNum ?? 0, "图片去衣", 1);
      case AiType.clothesVideo:
        return Tuple3(userService.user.aiVideoMoveClothesNum ?? 0, "视频去衣", 5);
      case AiType.gifVideo:
        return Tuple3(userService.user.aiGifVideoNum ?? 0, "GIF视频", 6);
    }
  }

  ///选择消耗类型
  ///[freeAiNum] 免费的次数
  ///[costGold] 消耗的金币
  ///[userGold] 用户的金币
  static _checkAiType({
    required int freeAiNum,
    required double costGold,
    required double userGold,
  }) {
    if (freeAiNum > 0) {
      return AiCostType.num;
    }
    return userGold >= costGold ? AiCostType.gold : AiCostType.fail;
  }

  ///提交制作
  ///[type] 上传的类型 1-图片去衣 2-图片换脸 3-视频换脸 4-自定义换脸 5-视频去衣 6-GIF视频
  ///[stencilId] 模板id
  ///[bytes] 图片的字节流
  static void _onMakeConfirm(int type, String stencilId, Uint8List bytes,
      {File? file}) async {
    var resp;
    if (type == 5 || type == 6) {
      final milliseconds = DateTime.now().microsecondsSinceEpoch;
      final fileName = '$milliseconds.mp4';
      resp = await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            //先上报阿里云，获取预签名
            Tuple2<String, String> step1 =
                await Api.createAiVideoClothOrder(fileName: fileName);
            if (step1.item1.isNotEmpty &&
                step1.item2.isNotEmpty &&
                file != null) {
              //上传视频
              final step2 = await Api.createAiVideoClothOrder2(
                  signUrl: step1.item2, file: file);
              if (step2) {
                //上传成功，创建订单
                return await Api.createAiVideoClothOrder3(
                  sourcePath: step1.item1,
                  fileType: type,
                );
              }
            }
          });
      if (resp) {
        showToast('提交成功');
      }
      Get.find<UserService>().updateAll();
      Get.back();
    } else {
      logger.d('开始制作换脸，type: $type, stencilId: $stencilId');
      final future =
          Api.createAiBoxOrder(type: type, file: bytes, stencilId: stencilId);
      resp = await FutureLoadingDialog(future).showUnsafe();
      ApiCode.handle(
        resp,
        successToast: '提交成功',
        onSuccess: () {
          Get.find<UserService>().updateAll();
          Get.back();
        },
      );
    }
  }
}
