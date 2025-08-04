import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/image_view.dart';
import '../../../model/gift/user_bag_model.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';

class ChatUserBagCell extends StatelessWidget {
  final UserBagModel model;
  final bool selected;
  final VoidCallback onTap;
  const ChatUserBagCell(
    this.model, {
    super.key,
    required this.selected,
    required this.onTap,
  });

  Widget _buildImage() => ImageView(
        src: model.giftImg,
        width: 63.w,
        height: 63.w,
        fit: BoxFit.cover,
      );

  Widget _buildName() => Text(
        model.giftName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: COLOR.color_B4B5B9,
          fontSize: 10.w,
          fontWeight: FontWeight.w500,
        ),
      );

  @override
  Widget build(BuildContext context) => Container(
        width: 74.w,
        decoration: BoxDecoration(
          border: selected ? Border.all(color: COLOR.chatPrimary) : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildImage(),
            10.verticalSpaceFromWidth,
            _buildName(),
          ],
        ),
      ).onOpaqueTap(onTap);
}
