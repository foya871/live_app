import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/color.dart';

class ChatOnlineDot extends StatelessWidget {
  final bool? isOnline;

  const ChatOnlineDot(this.isOnline, {super.key});

  @override
  Widget build(BuildContext context) {
    if (isOnline != true) return const SizedBox.shrink();
    return Container(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: COLOR.white,
      ),
      width: 8.w,
      alignment: Alignment.center,
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: COLOR.color_42F901,
        ),
        width: 6.w,
      ),
    );
  }
}
