import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../components/circle_image.dart';
import '../../../../../utils/color.dart';
import 'chat_call_waiting_avatar_tips.dart';

// 接听者看到的拨打中的头像
// avatar是拨打者的头像
class ChatCallCalleeAvatarCell extends StatefulWidget {
  final String avatar;
  final Future<String?>? tipsFuture;
  const ChatCallCalleeAvatarCell(this.avatar,
      {super.key, required this.tipsFuture});
  @override
  State<ChatCallCalleeAvatarCell> createState() => _State();
}

class _State extends State<ChatCallCalleeAvatarCell> {
  @override
  void initState() {
    super.initState();
  }

  Widget _buildAvatar() => AvatarGlow(
        glowColor: COLOR.chatPrimary,
        glowRadiusFactor: 0.3,
        child: CircleImage.network(widget.avatar, size: 118.w),
      );

  Widget _buildTips() => FutureBuilder(
      future: widget.tipsFuture,
      builder: (context, snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.waiting:
            // return SizedBox(height: 20.w, width: 20, child: const BaseLoadingWidget());
            return const SizedBox.shrink();
          default:
            final tips = snapshot.data ?? '';
            if (tips.isNotEmpty) {
              return ChatCallWaitingAvatarTips(tips);
            }
            return const SizedBox.shrink();
        }
      });

  @override
  Widget build(BuildContext context) => Stack(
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
