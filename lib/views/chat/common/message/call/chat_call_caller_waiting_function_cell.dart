import 'package:flutter/material.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/views/chat/common/message/call/chat_call_image_button.dart';
// ignore: implementation_imports
import 'package:tencent_calls_uikit/src/ui/widget/calls/calls_function_widget.dart';

///
/// see: [CallsFunctionWidget._buildVideoCallerWaitingView]
///
class ChatCallCallerWaitingFunctionCell extends StatelessWidget {
  final Function handleSwitchCamera;
  final Function handleHangup;
  final Function handleOpenCloseCamera;
  final Function handleOpenBlurBackground;

  const ChatCallCallerWaitingFunctionCell({
    super.key,
    required this.handleSwitchCamera,
    required this.handleHangup,
    required this.handleOpenCloseCamera,
    required this.handleOpenBlurBackground,
  });
  @override
  Widget build(BuildContext context) => Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            ChatCallImageButton(
              asset: AppImagePath.chat_call_hangup,
              onTap: () => handleHangup(),
              tips: '取消拨打',
            )
          ]),
        ],
      );
}
