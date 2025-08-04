import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';

import '../../../../../utils/color.dart';

class ChatCallWaitingDescCell extends StatelessWidget {
  const ChatCallWaitingDescCell({super.key});

  @override
  Widget build(BuildContext context) => Text(
        TUICallKit.instance.state.selfUser.callRole == TUICallRole.caller
            ? '正在等待对方接受邀请...'
            : '正在呼叫您',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 18.w,
          fontWeight: FontWeight.w500,
        ),
      );
}
