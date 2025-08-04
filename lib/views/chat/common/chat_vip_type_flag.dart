import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../assets/styles.dart';
import '../../../utils/color.dart';
import '../../../utils/vip_utils.dart';

class ChatVipTypeFlag extends StatelessWidget {
  final bool expired;
  final int vipType;
  const ChatVipTypeFlag(
      {this.expired = false, required this.vipType, super.key});

  Widget _buildExpire(String name) => name.isEmpty
      ? const SizedBox.shrink()
      : Container(
          padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.w),
          decoration: BoxDecoration(
            color: COLOR.color_6A6A6A,
            borderRadius: Styles.borderRadius.all(4.w),
          ),
          alignment: Alignment.center,
          child: Text(
            name,
            style: TextStyle(color: COLOR.white, fontSize: 12.w),
          ),
        );

  @override
  Widget build(BuildContext context) {
    if (expired) {
      return _buildExpire(VipUtils.getVipTypeName(vipType));
    } else {
      final image = VipUtils.getVipTypeToImagePath(vipType);
      if (image.isEmpty) return const SizedBox.shrink();
      return Image.asset(image, width: 38.w, height: 17.w);
    }
  }
}
