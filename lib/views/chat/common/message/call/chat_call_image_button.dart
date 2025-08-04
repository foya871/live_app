import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../components/circle_image.dart';
import '../../../../../utils/color.dart';

class ChatCallImageButton extends StatelessWidget {
  final String asset;
  final VoidCallback onTap;
  final String tips;

  const ChatCallImageButton({
    required this.asset,
    required this.onTap,
    super.key,
    required this.tips,
  });
  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onTap,
            child: CircleImage.asset(asset, size: 80.w),
          ),
          3.verticalSpaceFromWidth,
          Text(
            tips,
            style: TextStyle(color: COLOR.white, fontSize: 12.w),
          ),
        ],
      );
}
