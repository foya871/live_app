import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:live_app/views/chat/common/chat_input_operation_widget.dart';
import 'package:tencent_cloud_chat_common/base/tencent_cloud_chat_theme_widget.dart';
import 'package:tencent_cloud_chat_common/data/theme/text_style/text_style.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_input/mobile/tencent_cloud_chat_message_input_mobile.dart';

import '../../../../generate/app_image_path.dart';
import '../../../../utils/extension.dart';
import 'chat_message_input_send_button.dart';

class ChatMessageInputMobile extends TencentCloudChatMessageInputMobile {
  const ChatMessageInputMobile(
      {super.key, required super.inputData, required super.inputMethods});

  @override
  State<TencentCloudChatMessageInputMobile> createState() => _State();
}

class _State extends TencentCloudChatMessageInputMobileCustomizeState {
  @override
  void initState() {
    setShowStickerPanel(true);
    super.initState();
  }

  Widget _buildMicIcon(TencentCloudChatTextStyle textStyle) => Image.asset(
        AppImagePath.chat_input_mic,
        width: textStyle.inputAreaIcon,
        height: textStyle.inputAreaIcon,
      );

  Widget _buildSendButton() =>
      const ChatMessageInputSendButton().onTap(sendTextMessage);

  @override
  bool setStateOnFocusChange(bool hasFocus) {
    if (hasFocus) {
      setShowKeyboard(true);
      setShowStickerPanel(false);
    } else {
      setShowKeyboard(false);
      setShowStickerPanel(true);
    }
    return true;
  }

  @override
  Widget? buildStickerPanelWidget() {
    return ChatInputOperationWidget(
      inputMethods: widget.inputMethods,
      inputData: widget.inputData,
    );
  }

  @override
  double? getBottomContainerHeight() => showStickerPanel ? 80.w : null;

  @override
  Widget? buildInputWidget(BoxConstraints constraints) {
    return TencentCloudChatThemeWidget(
      build: (_, colorTheme, textStyle) {
        return Row(
          children: [
            buildMic(colorTheme, textStyle, icon: _buildMicIcon(textStyle)),
            Expanded(child: buildInputTextFieldWithStyle(colorTheme)),
            6.horizontalSpace,
            _buildSendButton(),
          ],
        );
      },
    );
  }

  // @override
  // Widget defaultBuilder(BuildContext context) =>
}
