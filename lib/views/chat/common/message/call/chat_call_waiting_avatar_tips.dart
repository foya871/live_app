import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../assets/styles.dart';
import '../../../../../utils/color.dart';

// 打视频时，头像下的文字提示
// 6金币/1分钟，月卡粉丝团
class ChatCallWaitingAvatarTips extends StatelessWidget {
  final String tips;
  const ChatCallWaitingAvatarTips(this.tips, {super.key});
  @override
  Widget build(BuildContext context) {
    if (tips.isEmpty) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(
        color: COLOR.black,
        borderRadius: Styles.borderRadius.all(13.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3),
      child: Text(
        tips,
        style: TextStyle(color: COLOR.chatPrimary, fontSize: 12.w),
      ),
    );
  }
}
