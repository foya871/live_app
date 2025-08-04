import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';

import '../../../../../components/animate/slide_toggle_widget.dart';
import '../../../../../components/easy_toast.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../event_bus/event_bus.dart';
import '../../../../../event_bus/events/chat_call_base_event.dart';
import '../../../../../event_bus/events/chat_call_internal_error_event.dart';
import '../../../../../event_bus/events/chat_call_no_gold_event.dart';
import '../../../../../event_bus/events/chat_call_relation_deny_event.dart';
import '../../../../../event_bus/events/chat_call_warn_gold_event.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../utils/dialog_utils.dart';
import '../../popup/chat_call_warn_gold_snackbar.dart';
import '../../popup/chat_gift_bottom_sheet.dart';
import 'chat_call_gold_warn_cell.dart';
import 'chat_call_image_button.dart';
import 'data/chat_call_state_custom.dart';

/// 通话中 操作按钮区
class ChatCallAcceptedFunctionCell extends StatefulWidget {
  final Function handleSwitchMic;
  final Function handleSwitchAudioDevice;
  final Function handleOpenCloseCamera;
  final Function handleHangup;
  final Function handleOpenBlurBackground;
  final Function handleSwitchCamera;
  const ChatCallAcceptedFunctionCell({
    super.key,
    required this.handleSwitchMic,
    required this.handleSwitchAudioDevice,
    required this.handleOpenCloseCamera,
    required this.handleHangup,
    required this.handleOpenBlurBackground,
    required this.handleSwitchCamera,
  });

  @override
  State<ChatCallAcceptedFunctionCell> createState() =>
      _ChatCallAcceptedFunctionCellState();
}

class _ChatCallAcceptedFunctionCellState
    extends SafeState<ChatCallAcceptedFunctionCell> {
  final warnCellController = SlideToggleWidgetController();
  late final StreamSubscription chatEventSubs;

  @override
  void initState() {
    chatEventSubs = EventBusInst.listen<ChatCallBaseEvent>((event) {
      switch (event) {
        case ChatCallWarnGoldEvent _:
          warnCellController.expand();
          ChatCallWarnGoldSnackbar().show();
          return;
        case ChatCallWarnGoldDelayedHangUpEvent _ || ChatCallNoGoldEvent _:
          widget.handleHangup();
          EasyToast.show('账户余额不足');
          return;
        case ChatCallInternalErrorEvent e:
          widget.handleHangup();
          EasyToast.show(e.desc);
          return;
        case ChatCallRelationDenyEvent e:
          widget.handleHangup();
          final isGold = e.reasonTypeDesc == '账户余额不足';
          if (isGold) {
            DialogUtils.showGoldNotEnoughDialog();
            return;
          }
          EasyToast.show(e.reasonTypeDesc);
          return;
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    chatEventSubs.cancel();
    super.dispose();
  }

  bool get isSpeakerphoneOn =>
      TUICallKit.instance.state.audioDevice ==
      TUIAudioPlaybackDevice.speakerphone;

  bool get isMicOn => !TUICallKit.instance.state.isMicrophoneMute;

  bool get isCameraOpen => TUICallKit.instance.state.isCameraOpen;

  Widget _buildSpeakerphoneButton() => ChatCallImageButton(
        asset: isSpeakerphoneOn
            ? AppImagePath.chat_call_speaker_phone_on
            : AppImagePath.chat_call_speaker_phone_off,
        onTap: () => widget.handleSwitchAudioDevice(),
        tips: isSpeakerphoneOn ? '扬声器已开' : '扬声器已关',
      );

  Widget _buildMicButton() => ChatCallImageButton(
        asset: isMicOn
            ? AppImagePath.chat_call_mic_on
            : AppImagePath.chat_call_mic_off,
        onTap: () => widget.handleSwitchMic(),
        tips: isMicOn ? '麦克风已开' : '麦克风已关',
      );

  Widget _buildCameraSwitchButton() => ChatCallImageButton(
        asset: AppImagePath.chat_call_camera_switch,
        onTap: () => widget.handleSwitchCamera(),
        tips: '翻转摄像头',
      );

  Widget _buildCameraOpenCloseButton() => ChatCallImageButton(
        asset: isCameraOpen
            ? AppImagePath.chat_call_camera_on
            : AppImagePath.chat_call_camera_off,
        onTap: () => widget.handleOpenCloseCamera(),
        tips: isCameraOpen ? '蒙面拨打' : '已蒙面拨打',
      );

  Widget _buildHangupButton() => ChatCallImageButton(
        asset: AppImagePath.chat_call_hangup,
        onTap: () => widget.handleHangup(),
        tips: '取消拨打',
      );

  Widget _buildGiftButton() => ChatCallImageButton(
        asset: AppImagePath.chat_call_gift,
        onTap: () {
          final otherSide = ChatCallStateCustom.instance.otherSideID;
          if (otherSide == null) return;
          final userID = otherSide.$1;
          ChatGiftBottomSheet.user(userID).show();
        },
        tips: '礼物',
      );

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSpeakerphoneButton(),
              _buildMicButton(),
              _buildCameraSwitchButton(),
            ],
          ),
          20.verticalSpaceFromWidth,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCameraOpenCloseButton(),
              _buildHangupButton(),
              if (TUICallKit.instance.state.scene == TUICallScene.singleCall)
                _buildGiftButton(),
            ],
          ),
          20.verticalSpaceFromWidth,
          ChatCallGoldWarnCell(controller: warnCellController),
        ],
      );
}
