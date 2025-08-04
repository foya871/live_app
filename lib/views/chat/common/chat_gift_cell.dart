import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/image_view.dart';
import '../../../model/gift/gift_model.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';

class ChatGiftCell extends StatelessWidget {
  final GiftModel model;
  final bool selected;
  final VoidCallback onTap;
  const ChatGiftCell(
    this.model, {
    super.key,
    required this.selected,
    required this.onTap,
  });

  Widget _buildImage() => ImageView(
        src: model.giftImg,
        width: 68.w,
        height: 68.w,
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

  Widget _buildPrice() => Text(
        '${model.price.toStringAsShort()} 金币',
        style: TextStyle(
          color: COLOR.color_B4B5B9,
          fontSize: 10.w,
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
            13.verticalSpaceFromWidth,
            _buildName(),
            8.verticalSpaceFromWidth,
            _buildPrice(),
          ],
        ),
      ).onOpaqueTap(onTap);
}
