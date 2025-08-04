import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/color.dart';

class ChatUnreadCountBadge extends StatelessWidget {
  final String? badge;
  final Widget child;
  const ChatUnreadCountBadge({super.key, this.badge, required this.child});

  const ChatUnreadCountBadge.count({super.key, int? count, required this.child})
      : badge = (count == null || count == 0)
            ? null
            : count > 99
                ? '99+'
                : '$count';
  @override
  Widget build(BuildContext context) {
    if (badge == null || badge!.isEmpty) return child;
    return Badge(
      label: Text(badge!),
      backgroundColor: COLOR.color_FF522F,
      textStyle: TextStyle(color: COLOR.white, fontSize: 10.w),
      padding: EdgeInsets.zero,
      child: child,
    );
  }
}
