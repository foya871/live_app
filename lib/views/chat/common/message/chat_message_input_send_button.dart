import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tencent_cloud_chat_common/base/tencent_cloud_chat_theme_widget.dart';
import 'package:tencent_cloud_chat_common/cross_platforms_adapter/tencent_cloud_chat_screen_adapter.dart';

double _getWidth(double w) => TencentCloudChatScreenAdapter.getWidth(w);
double _getHeight(double h) => TencentCloudChatScreenAdapter.getHeight(h);

class ChatMessageInputSendButton extends StatelessWidget {
  const ChatMessageInputSendButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TencentCloudChatThemeWidget(
      build: (_, colorTheme, textStyle) {
        return Container(
          width: 68.w,
          height: 30.w,
          decoration: BoxDecoration(
            color: colorTheme.inputAreaIconColor,
            borderRadius: BorderRadius.circular(22),
          ),
          padding: EdgeInsets.symmetric(
              horizontal: _getWidth(12), vertical: _getHeight(3)),
          alignment: Alignment.center,
          child: Text(
            '发送',
            style:
                TextStyle(color: Colors.white, fontSize: textStyle.fontsize_14),
          ),
        );
      },
    );
  }
}
