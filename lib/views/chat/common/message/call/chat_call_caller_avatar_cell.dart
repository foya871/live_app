import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/image_view.dart';
import 'chat_call_waiting_avatar_tips.dart';

// 拨打者看到的拨打中的头像
// avatar是接听者的头像
class ChatCallCallerAvatarCell extends StatelessWidget {
  final String avatar;
  final String tips;
  const ChatCallCallerAvatarCell(this.avatar, {super.key, required this.tips});

  Widget _buildAvatar() => ImageView(
        src: avatar,
        width: 118.w,
        height: 118.w,
        borderRadius: Styles.borderRadius.all(12.w),
      );

  Widget _buildTips() => ChatCallWaitingAvatarTips(tips);

  @override
  Widget build(BuildContext context) {
    if (tips.isEmpty) return _buildAvatar();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildAvatar(),
        Positioned.fill(
          bottom: -10.w,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: _buildTips(),
          ),
        )
      ],
    );
  }
}
