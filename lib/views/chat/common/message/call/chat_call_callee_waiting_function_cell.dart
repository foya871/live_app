import 'dart:async';

import 'package:flutter/material.dart';
// ignore: implementation_imports
import 'package:tencent_calls_uikit/src/ui/widget/calls/calls_function_widget.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';

import '../../../../../components/easy_toast.dart';
import '../../../../../event_bus/event_bus.dart';
import '../../../../../event_bus/events/chat_call_base_event.dart';
import '../../../../../event_bus/events/chat_call_internal_error_event.dart';
import '../../../../../event_bus/events/chat_call_relation_deny_event.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../http/api/api.dart';
import '../../../../../utils/dialog_utils.dart';
import 'chat_call_image_button.dart';
import 'data/chat_call_report_observer.dart';
import 'data/chat_call_state_custom.dart';

///
/// see: [CallsFunctionWidget._buildAudioAndVideoCalleeWaitingView]
///
class ChatCallCalleeWaitingFunctionCell extends StatefulWidget {
  final Function handleReject;
  final Function handleAccept;
  const ChatCallCalleeWaitingFunctionCell(
      {required this.handleReject, required this.handleAccept, super.key});

  @override
  State<ChatCallCalleeWaitingFunctionCell> createState() =>
      _ChatCallCalleeWaitingFunctionCellState();
}

class _ChatCallCalleeWaitingFunctionCellState
    extends State<ChatCallCalleeWaitingFunctionCell> {
  late final StreamSubscription subs;
  bool _accepted = false;
  @override
  void initState() {
    subs = EventBusInst.listen<ChatCallBaseEvent>((event) {
      switch (event) {
        case ChatCallInternalErrorEvent e:
          widget.handleReject();
          EasyToast.show(e.desc);
          return;
        case ChatCallRelationDenyEvent e:
          widget.handleReject();
          final isGold = e.reasonTypeDesc == '账户余额不足';
          if (isGold) {
            DialogUtils.showGoldNotEnoughDialog();
            return;
          }
          EasyToast.show(e.reasonTypeDesc);
          return;
        default:
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    subs.cancel();
    super.dispose();
  }

  Widget _buildAcceptBtn() => FutureBuilder(
        future: () async {
          await Future.delayed(const Duration(milliseconds: 200));
          return ChatCallStateCustom.instance.receiver?.relationInfoFuture;
        }(),
        builder: (context, snapshot) {
          String tips = '';

          VoidCallback onTap = () {};
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              tips = '请稍候...';
              break;
            default:
              final info = snapshot.data;
              if (info == null) {
                tips = '获取信息错误!';
              } else {
                if (info.canCall) {
                  tips = '视频接听';
                  onTap = () async {
                    if (_accepted) return;
                    _accepted = true;
                    widget.handleAccept();
                    if (!ChatCallReportObserver.instance.onAcceptCall()) {
                      await Future.delayed(const Duration(milliseconds: 200));
                      widget.handleReject();
                    }
                  };
                } else {
                  tips = info.reasonTypeDesc;
                }
              }
          }
          return ChatCallImageButton(
            asset: AppImagePath.chat_call_video_accept,
            onTap: onTap,
            tips: tips,
          );
        },
      );

  @override
  Widget build(BuildContext context) => Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildAcceptBtn(),
              ChatCallImageButton(
                asset: AppImagePath.chat_call_hangup,
                onTap: () {
                  Api.sendJsonLog({
                    'type': 'REJECT_CALL',
                    'role': TUICallKit.instance.state.selfUser.callRole,
                    'roomId': TUICallKit.instance.state.roomId.intRoomId,
                    'otherSideID': ChatCallStateCustom.instance.otherSideID?.$1,
                  });
                  widget.handleReject();
                },
                tips: '拒接',
              ),
            ],
          )
        ],
      );
}
