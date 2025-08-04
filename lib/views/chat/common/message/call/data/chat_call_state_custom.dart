import 'dart:async';

import 'package:dio/dio.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';

import '../../../../../../http/api/api.dart';
import '../../../../../../model/anchor/call_relation_info_resp.dart';
import '../../../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';

// 自己作为拨打者时的信息
class ChatCallStateCustomDialer {
  String calleeUserID;
  String calleeGroupID;
  CallRelationInfoResp relationInfo;
  ChatCallStateCustomDialer({
    this.calleeUserID = '',
    this.calleeGroupID = '',
    required this.relationInfo,
  });
}

class ChatOnCallReceivedInfo {
  final String callId;
  final String callerId;
  final List<String> calleeIdList;
  final TUICallMediaType mediaType;
  final CallObserverExtraInfo info;

  ChatOnCallReceivedInfo({
    required this.callId,
    required this.callerId,
    required this.calleeIdList,
    required this.mediaType,
    required this.info,
  });
}

// 自己作为接听者的信息
class ChatCallStateCustomReceiver {
  String callerUserID;
  String callerGroupID;
  ChatOnCallReceivedInfo onCallReceivedInfo;

  late Future<CallRelationInfoResp?> _relationInfoFuture;
  final _cancelToken = CancelToken();

  ChatCallStateCustomReceiver({
    this.callerUserID = '',
    this.callerGroupID = '',
    required this.onCallReceivedInfo,
  }) {
    // 目前只支持单人
    _relationInfoFuture = Api.getBloggerCallRelationInfoAsReceiver(
      callerUserID.intUserId,
      cancelToken: _cancelToken,
      retry: 3,
    );
  }

  void dispose() {
    _cancelToken.cancel();
  }

  Future<String?> get waitTipsFuture async {
    final info = await _relationInfoFuture;
    return info?.receiverWaitingTips;
  }

  Future<CallRelationInfoResp?> get relationInfoFuture => _relationInfoFuture;
}

class ChatCallStateCustom extends CallStateCustom {
  static final _instance = ChatCallStateCustom._();
  ChatCallStateCustom._();
  static ChatCallStateCustom get instance => _instance;
  DateTime? _connectFailedAt;
  DateTime? _connectSuccessAt;
  // busy为true不代表正在通话中
  // busy为false也不代码不在通话中
  // busy只代表当前这次调用是否完成
  bool busy = false;

  ChatCallStateCustomDialer? dialer;
  ChatCallStateCustomReceiver? receiver;

  @override
  void cleanState() {
    busy = false;

    dialer = null;

    receiver?.dispose();
    receiver = null;

    super.cleanState();
  }

  // (userID, groupID)
  (String, String)? get otherSideID {
    if (dialer != null) {
      return (dialer!.calleeUserID, dialer!.calleeGroupID);
    }
    if (receiver != null) {
      return (receiver!.callerUserID, receiver!.callerGroupID);
    }
    return null;
  }

  // 拨打者-开始通话
  void initAsDialer(
      {required String? calleeUserID,
      required String? calleeGroupID,
      required CallRelationInfoResp relationInfo}) {
    dialer = ChatCallStateCustomDialer(
      calleeUserID: calleeUserID ?? '',
      calleeGroupID: calleeGroupID ?? '',
      relationInfo: relationInfo,
    );
  }

  void initAsReceiver({
    required String callerUserID,
    required String callerGroupID,
    required ChatOnCallReceivedInfo onCallReceivedInfo,
  }) {
    receiver = ChatCallStateCustomReceiver(
      callerUserID: callerUserID,
      callerGroupID: callerGroupID,
      onCallReceivedInfo: onCallReceivedInfo,
    );
  }

  void onConnectFailed() {
    _connectSuccessAt = null;
    if (_connectFailedAt == null) {
      _connectFailedAt = DateTime.now();
      if (TUICallKit.instance.state.selfUser.callStatus != TUICallStatus.none) {
        Future.delayed(const Duration(seconds: 30), _doHangUp);
      }
    }
  }

  void onConnectSuccess() {
    _connectFailedAt = null;
    _connectSuccessAt ??= DateTime.now();
  }

  Future<void> _doHangUp() async {
    if (_connectSuccessAt != null) return;
    if (_connectFailedAt == null) return;
    if (TUICallKit.instance.state.selfUser.callStatus != TUICallStatus.none) {
      await TUICallKit.instance.manager.hangup();
    }
  }
}
