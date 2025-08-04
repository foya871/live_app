import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/routes/routes.dart';

import '../../../../components/easy_animate_expandable_button.dart';
import '../../../../generate/app_image_path.dart';

void _defaultOnTap() => Get.toNamed(Routes.aiHome);

class AiEntryFabWrapper extends StatelessWidget {
  final EasyAnimateExpandableButtonController controller;
  final VoidCallback? onTap;
  final Widget child;
  final double? right;
  final double? bottom;

  const AiEntryFabWrapper({
    super.key,
    required this.controller,
    this.onTap = _defaultOnTap,
    this.right,
    this.bottom,
    required this.child,
  });

  @override
  Widget build(BuildContext context) =>
      NotificationListener<UserScrollNotification>(
        onNotification: (notification) {
          if (notification.metrics.axis == Axis.vertical) {
            if (notification.direction == ScrollDirection.idle) {
              controller.expand();
            } else {
              controller.collapse();
            }
          }
          return false;
        },
        child: Stack(
          children: [
            child,
            Positioned(
              right: right ?? 0.w,
              bottom: bottom ?? 120.w,
              child: EasyAnimateExpandableButton(
                controller: controller,
                collapseWidget: Image.asset(
                  AppImagePath.ai_fab_entry_small,
                  height: 62.w,
                  width: 26.w,
                ),
                expandWidget: Image.asset(
                  AppImagePath.ai_fab_entry_big,
                  height: 62.w,
                  width: 74.w,
                ),
                onTapCollapse: onTap,
                onTapExpand: onTap,
              ),
            ),
          ],
        ),
      );
}
