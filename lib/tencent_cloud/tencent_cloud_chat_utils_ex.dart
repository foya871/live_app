import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_message/model/tencent_cloud_chat_message_separate_data.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../components/easy_toast.dart';
import '../../components/popup/dialog/future_loading_dialog.dart';
import '../../http/api/api.dart';
import '../../model/anchor/call_relation_info_resp.dart';
import '../../model/chat/chat_models.dart';
import '../../model/gift/gift_model.dart';
import '../../model/gift/user_bag_model.dart';
import '../../services/user_service.dart';
import '../../utils/logger.dart';
import '../../views/chat/common/message/call/data/chat_call_state_custom.dart';
import '../generate/app_image_path.dart';
import '../utils/dialog_utils.dart';
import '../utils/utils.dart';
import '../views/chat/common/chat_call_effect_initial.dart';
import 'message_custom/message_custom_gift.dart';
import 'message_custom/message_custom_recv_red_envelope.dart';
import 'message_custom/message_custom_send_red_envelope.dart';
import 'tencent_cloud_chat_extenstion.dart';

abstract class TencentCloudChatUtilsEx {
  static Future<void> sendSendRedEnvelopeMessage(
    RedEnvelopeModel model, {
    String? userID,
    String? groupID,
  }) async {
    final message = MessageCustomSendRedEnvelope.fromModel(model);
    await TencentCloudChatPlusUtils.message.sendCustom(
      message,
      userID: userID,
      groupID: groupID,
    );
  }

  static Future<void> sendRecvRedEnvelopeMessage({
    required RedEnvelopeModel model,
    String? userID,
    String? groupID,
  }) async {
    final message = MessageCustomRecvRedEnvelope.fromModel(model);

    await TencentCloudChatPlusUtils.message.sendCustom(
      message,
      userID: userID,
      groupID: groupID,
    );
  }

  static Future<void> sendGiftMessage(
    GiftModel gift, {
    TencentCloudChatMessageSeparateDataProvider? dataProvider,
    String? userID,
    String? groupID,
  }) async {
    final message = MessageCustomGift(
      giftId: gift.id,
      giftName: gift.giftName,
      giftPrice: gift.price,
      giftImg: gift.giftImg,
      charmValue: gift.charmValue,
    );

    await TencentCloudChatPlusUtils.message.sendCustom(
      message,
      userID: userID,
      groupID: groupID,
    );
  }

  static Future<void> sendUserBagGiftMessage(
    UserBagModel userGift, {
    String? userID,
    String? groupID,
  }) async {
    final message = MessageCustomGift(
      giftId: userGift.giftId,
      giftName: userGift.giftName,
      giftPrice: userGift.giftPrice,
      giftImg: userGift.giftImg,
      charmValue: userGift.charmValue,
    );

    await TencentCloudChatPlusUtils.message.sendCustom(
      message,
      userID: userID,
      groupID: groupID,
    );
  }

  static void startCall() {}

  static void startGroupVideoCall() {
    if (GetPlatform.isWeb) {
      final isVip = Get.find<UserService>().user.vipType! > 0;
      if (isVip) {
        /// 跳转企业签名包
        Utils.jump2IosDownload();
        return;
      }
      DialogUtils.showGoldNotEnoughDialog();
      return;
    }
  }

  static Future<void> startC2CVideoCallByUserID(String? userID,
      {CallRelationInfoResp? relationInfo}) async {
    if (TencentCloudChatUtils.checkString(userID) == null) {
      EasyToast.show('呼叫用户错误');
      return;
    }
    final userId = userID!.maybeIntUserId;
    if (userId == null) {
      EasyToast.show('呼叫用户错误');
      return;
    }
    return startC2CVideoCall(userId, relationInfo: relationInfo);
  }

  static Future<void> startC2CVideoCall(int userId,
      {CallRelationInfoResp? relationInfo}) async {
    if (kIsWeb) {
      final isVip = Get.find<UserService>().user.vipType! > 0;
      if (isVip) {
        /// 跳转企业签名包
        Utils.jump2IosDownload();
        return;
      }
      DialogUtils.showGoldNotEnoughDialog();
      return;
    }
    final us = Get.find<UserService>();
    if (!us.isBlogger && !us.isVip) {
      DialogUtils.showOpenVipDialog();
      return;
    }
    if (ChatCallStateCustom.instance.busy) {
      return;
    }
    if (TUICallKit.instance.state.selfUser.callStatus != TUICallStatus.none) {
      return;
    }
    try {
      ChatCallStateCustom.instance.busy = true;
      await _startC2CVideoCall(userId, relationInfo: relationInfo);
    } finally {
      ChatCallStateCustom.instance.busy = false;
    }
  }

  static _startC2CVideoCall(int userId,
      {CallRelationInfoResp? relationInfo}) async {
    if (GetPlatform.isWeb) {
      final isVip = Get.find<UserService>().user.vipType! > 0;
      if (isVip) {
        /// 跳转企业签名包
        Utils.jump2IosDownload();
        return;
      }
      DialogUtils.showGoldNotEnoughDialog();
      return;
    }
    if (userId == 0) {
      EasyToast.show('呼叫用户错误');
      return;
    }

    if (Get.find<UserService>().user.userId == userId) {
      EasyToast.show('不能和自己聊天哦');
      return;
    }

    if (relationInfo == null) {
      final future = Api.getBloggerCallRelationInfoAsDialer(userId);
      relationInfo = await FutureLoadingDialog(future, tips: '获取信息中...').show();
    }
    if (relationInfo == null) {
      EasyToast.show('获取信息失败');
      return;
    }
    if (!relationInfo.canCall) {
      final isGold = relationInfo.reasonTypeDesc == '账户余额不足';
      if (isGold) {
        DialogUtils.showGoldNotEnoughDialog();
        return;
      }
      EasyToast.show(relationInfo.reasonTypeDesc);
      return;
    }
    final userID = userId.tencentUserID;
    TUIOfflinePushInfo offlinePushInfo = TUIOfflinePushInfo();
    offlinePushInfo.title = "视频通话";
    offlinePushInfo.desc = "邀请您进行通话～～～";
    offlinePushInfo.iOSSound = AppImagePath.sounds__new_message;
    offlinePushInfo.ignoreIOSBadge = false;
    offlinePushInfo.androidOPPOChannelID = "Flutter TUICallKit";
    offlinePushInfo.androidVIVOClassification = 1;
    offlinePushInfo.androidFCMChannelID = "fcm_push_channel";
    offlinePushInfo.androidHuaWeiCategory = "Flutter TUICallKit";
    offlinePushInfo.iOSPushType = TUICallIOSOfflinePushType.VoIP;
    TUICallParams params = TUICallParams();
    params.offlinePushInfo = offlinePushInfo;

    final res = await TUICallKit.instance.calls(
      [userId.tencentUserID],
      TUICallMediaType.video,
      params,
    );
    if (res.code.isEmpty) {
      // 开启美颜
      ChatCallEffectInitial.enableBeauty(true);
      // 更新下用户金币
      Get.find<UserService>().updateAPIAssetsInfo();
      Api.sendJsonLog({
        'type': 'START_CALL',
        'toUserId': userId,
        'role': TUICallKit.instance.state.selfUser.callRole,
        'roomId': TUICallKit.instance.state.roomId.intRoomId,
      });
      ChatCallStateCustom.instance.initAsDialer(
        calleeUserID: userID,
        calleeGroupID: null,
        relationInfo: relationInfo,
      );
      // 设置状态
    } else {
      // https://www.tencentcloud.com/zh/document/product/647/54901
      // https://cloud.tencent.com/document/product/647/38308 // TRTC
      final text = switch (res.code) {
        '-1203' => '当前正在通话中...',
        '-3307' => '请求通话超时...',
        _ => '通话错误:${res.code} ${res.message}'
      };

      logger.d('_startC2CVideoCall ${res.code} ${res.message}');
      if (text.isNotEmpty) {
        EasyToast.show(text);
      }
    }
  }
}
