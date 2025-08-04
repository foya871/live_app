import 'dart:async';

import 'package:get/get.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';

import '../../../../../../event_bus/event_bus.dart';
import '../../../../../../event_bus/events/chat_call_internal_error_event.dart';
import '../../../../../../event_bus/events/chat_call_warn_gold_event.dart';
import '../../../../../../http/api/api.dart';
import '../../../../../../services/storage_service.dart';
import '../../../../../../services/user_service.dart';
import '../../../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../../../../utils/utils.dart';
import '../../../chat_call_effect_initial.dart';
import 'chat_call_state_custom.dart';

// 没实际作用，辅助记录日志
final class _TimeInfo {
  DateTime? receivedAt;
  DateTime? beginAt;
  DateTime? endAt;

  int? get duration {
    if (beginAt == null) return null;
    if (endAt == null) return null;
    return endAt!.difference(beginAt!).inSeconds;
  }

  Map<String, dynamic> toJson() {
    final m = <String, dynamic>{};
    if (receivedAt != null) m['receivedAt'] = receivedAt?.toString();
    if (beginAt != null) m['beginAt'] = beginAt?.toString();
    if (endAt != null) m['endAt'] = endAt?.toString();
    if (beginAt != null && endAt != null) {
      m['duration'] = endAt!.difference(beginAt!).inSeconds;
    }
    return m;
  }
}

final class _LogTimeHelper {
  static final _m = <String, _TimeInfo>{};
  static _TimeInfo info(String callId) {
    var info = _m[callId];
    if (info != null) {
      return info;
    }
    info = _TimeInfo();
    _m[callId] = info;
    return info;
  }

  static void remove(String callId) => _m.remove(callId);
}

class ChatCallReportObserver {
  ChatCallReportObserver._();
  static final _instance = ChatCallReportObserver._();
  static ChatCallReportObserver get instance => _instance;

  Function()? onUserSigExpired;

  TUICallObserver get observer => _observer;

  bool onAcceptCall() {
    final info = ChatCallStateCustom.instance.receiver?.onCallReceivedInfo;
    if (info == null) {
      Api.sendJsonLog({
        'type': 'ON_CALL_RECEIVED_INFO_NULL',
        // 'callId':  TUICallKit.instance.state.selfUser.callRole.toString(),
        'roomId': TUICallKit.instance.state.roomId.intRoomId,
        'role': TUICallKit.instance.state.selfUser.callRole.toString(),
        'otherSideID': ChatCallStateCustom.instance.otherSideID?.$1,
      });

      final callId = Get.find<StorageService>().currentCallId ?? '';
      if (callId.isEmpty) {
        Api.sendJsonLog({
          'type': 'ON_CALL_RECIEVE_LOCALSTORE_NULL',
          'roomId': TUICallKit.instance.state.roomId.intRoomId,
          'role': TUICallKit.instance.state.selfUser.callRole.toString(),
          'otherSideID': ChatCallStateCustom.instance.otherSideID?.$1,
        });
        return false;
      }
      _reportCallStartAndPerMin(callId);
      return true;
    }
    _reportCallStartAndPerMin(info.callId);
    return true;
  }

  late final _observer = TUICallObserver(
    // 接听者才会调用
    onCallReceived: (callId, callerId, calleeIdList, mediaType, info) {
      _LogTimeHelper.info(callId).receivedAt = DateTime.now();
      _onCallReceived(
        callId: callId,
        callerId: callerId,
        calleeIdList: calleeIdList,
        mediaType: mediaType,
        info: info,
      );
    },

    // 双方都会调
    onCallBegin: (callId, mediaType, info) {
      // _reportCall(callId, info);
      // Utils.disableScreenshot();
      _LogTimeHelper.info(callId).beginAt = DateTime.now();
      Api.sendJsonLog({
        'type': 'ON_CALL_BEGIN',
        'callId': callId,
        'roomId': info.roomId.intRoomId,
        'role': info.role.toString(),
        'timeInfo': _LogTimeHelper.info(callId).toJson()
      });
    },
    // 双方都会调
    onCallEnd: (callId, mediaType, reason, userId, totalTime, info) {
      _LogTimeHelper.info(callId).endAt = DateTime.now();
      _reportCallEnd(callId, totalTime.toInt(), info);
      ChatCallEffectInitial.enableBeauty(false);
      Utils.enableScreenshot();
    },
    onCallNotConnected: (callId, mediaType, reason, userId, info) {
      ChatCallEffectInitial.enableBeauty(false);
      Utils.enableScreenshot();
    },

    onUserSigExpired: onUserSigExpired,
  );
  final _timers = <String, Timer>{};

  void _onCallReceived(
      {required String callId,
      required String callerId,
      required List<String> calleeIdList,
      required TUICallMediaType mediaType,
      required CallObserverExtraInfo info}) async {
    ///保存起来 做二次保险上报使用
    await Get.find<StorageService>().updateCurrentCallId(callId);

    Api.sendJsonLog({
      'type': 'ON_CALL_RECEIVED',
      'callId': callId,
      'callerId': callerId,
      'roomId': info.roomId.intRoomId,
      'role': info.role.toString(),
    });
    // 开启美颜
    ChatCallEffectInitial.enableBeauty(true);
    // 刷新下用户
    Get.find<UserService>().updateAll();
    // 调这里，表示本次是接听者
    // 设置全局状态
    final userId = callerId.maybeIntUserId;
    if (userId == null) {
      EventBusInst.fire(ChatCallInternalErrorEvent('获取呼叫者发生错误'));
      return;
    }
    // 这个时候接听界面已经弹出来了
    ChatCallStateCustom.instance.initAsReceiver(
      callerUserID: callerId,
      callerGroupID: info.chatGroupId,
      onCallReceivedInfo: ChatOnCallReceivedInfo(
        callId: callId,
        callerId: callerId,
        calleeIdList: calleeIdList,
        mediaType: mediaType,
        info: info,
      ),
    );
  }

  void _reportCallStartAndPerMin(String callId) async {
    if (_timers[callId] == null) {
      _reportCallInner(callId, 0);
      _timers[callId] = Timer.periodic(const Duration(minutes: 1), (_) {
        _reportCallInner(callId, _.tick);
      });
    }
    Api.sendJsonLog({
      'type': 'REPORT_CALL_ENTRY',
      'callId': callId,
      'otherSideID': ChatCallStateCustom.instance.otherSideID?.$1,
      // 'roomId': info.roomId.intRoomId,
      // 'role': info.role.toString(),
      'isBlogger': Get.find<UserService>().user.isBlogger,
      'timer': _timers[callId] == null,
    });
    Utils.disableScreenshot();
  }

  void _reportCallInner(String callId, int tick) {
    Api.sendJsonLog({
      'type': 'REPORT_CALL_PER_MIN',
      'callId': callId,
      'roomId': TUICallKit.instance.state.roomId.intRoomId,
      'role': TUICallKit.instance.state.selfUser.callRole.toString(),
      'isBlogger': Get.find<UserService>().user.isBlogger,
      'otherSideID': ChatCallStateCustom.instance.otherSideID?.$1,
      'tick': tick,
      'timeInfo': _LogTimeHelper.info(callId).toJson()
    });
    Api.reportBloggerOnCall(callId: callId).then((resp) async {
      if (resp == null) return;
      resp.fireIfNeed();
      if (resp.isWarnGold) {
        await Future.delayed(const Duration(seconds: 30));
        // 目前接受方才上报
        final receiver = ChatCallStateCustom.instance.receiver;
        if (receiver == null) return;
        if (callId != receiver.onCallReceivedInfo.callId) return;
        final fromUserID = receiver.callerUserID;
        final fromUserId = fromUserID.maybeIntUserId;
        if (fromUserId == null) return;
        final relationInfo = await Api.getBloggerCallRelationInfoAsReceiver(
          fromUserId,
          retry: 1,
        );
        // 只有callCall为true不挂，其余都挂
        if (relationInfo?.canCall == true) {
          return;
        }
        Api.sendJsonLog({
          'type': 'WARN_GOLD_DELAY_HANG_UP',
          'callId': callId,
          'fromUserID': fromUserID,
          'roomId': TUICallKit.instance.state.roomId.intRoomId,
          'role': TUICallKit.instance.state.selfUser.callRole.toString(),
          'timeInfo': _LogTimeHelper.info(callId).toJson()
        });
        EventBusInst.fire(ChatCallWarnGoldDelayedHangUpEvent());
      }
    });
  }

  Future<void> _reportCallEnd(
      String callId, int duration, CallObserverExtraInfo info) async {
    _timers.remove(callId)?.cancel();
    Api.sendJsonLog({
      'type': 'REPORT_CALL_END',
      'callId': callId,
      'otherSideID': ChatCallStateCustom.instance.otherSideID?.$1,
      'roomId': info.roomId.intRoomId,
      'role': info.role.toString(),
      'totalTime': duration,
      'timeInfo': _LogTimeHelper.info(callId).toJson()
    });
    _LogTimeHelper.remove(callId);
    await Api.reportBloggerCallEnd(
      callDuration: duration,
      callId: callId,
    );
  }
}
