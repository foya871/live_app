import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/animate/slide_toggle_widget.dart';
import '../../../../../routes/app_routes_jump.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';

class ChatCallGoldWarnCell extends StatefulWidget {
  final SlideToggleWidgetController? controller;
  const ChatCallGoldWarnCell({super.key, this.controller});

  @override
  State<ChatCallGoldWarnCell> createState() => _ChatCallGoldWarnCellState();
}

class _ChatCallGoldWarnCellState extends State<ChatCallGoldWarnCell> {
  late SlideToggleWidgetController _controller;

  @override
  void initState() {
    _controller = widget.controller ?? SlideToggleWidgetController();
    super.initState();
  }

  Widget _buildDot() => Container(
        decoration:
            const BoxDecoration(color: COLOR.white, shape: BoxShape.circle),
        width: 18.w,
        height: 18.w,
        alignment: Alignment.center,
        child: Container(
          decoration: const BoxDecoration(
              color: COLOR.chatPrimary, shape: BoxShape.circle),
          width: 8.w,
          height: 8.w,
        ),
      );

  Widget _buildLeft(double leftWidth) => Container(
        height: 44.w,
        width: leftWidth,
        alignment: Alignment.center,
        child: _buildDot(),
      ).onOpaqueTap(_controller.toggle);

  Widget _buildRight() => Container(
        height: 44.w,
        padding: EdgeInsets.symmetric(vertical: 3.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '去充值',
              style: TextStyle(color: COLOR.chatPrimary, fontSize: 14.w),
            ),
            Text(
              '已开启自动扣款',
              style: TextStyle(color: COLOR.color_919192, fontSize: 12.w),
            ),
          ],
        ),
      ).onOpaqueTap(Get.toWallet);

  @override
  Widget build(BuildContext context) {
    const width = 150.0;
    const leftWidth = 45.0;
    return SlideToggleWidget(
      controller: _controller,
      positon: SlideToggleWidgetPositon.right,
      childWidth: width,
      childVisibleWidth: leftWidth,
      child: Container(
        decoration: BoxDecoration(
          color: COLOR.black.withValues(alpha: 0.5),
          borderRadius: Styles.borderRadius.left(22.w),
        ),
        width: width,
        child: Row(
          children: [
            _buildLeft(leftWidth),
            _buildRight(),
          ],
        ),
      ),
    );
  }
}
