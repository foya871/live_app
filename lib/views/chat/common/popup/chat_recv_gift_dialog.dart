import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../components/image_view.dart';
import '../../../../components/popup/dialog/abstract_dialog.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../utils/color.dart';

// 开心收下
class ChatRecvGiftDialog extends AbstractDialog {
  ChatRecvGiftDialog()
      : super(backgroundColor: COLOR.transparent, barrierDismissible: false);

  @override
  Widget build() =>
      const _AnimatedImageWidget(imageUrl: AppImagePath.ai_palyer);
}

class _AnimatedImageWidget extends StatefulWidget {
  final String imageUrl;

  const _AnimatedImageWidget({required this.imageUrl});

  @override
  _AnimatedImageWidgetState createState() => _AnimatedImageWidgetState();
}

class _AnimatedImageWidgetState extends State<_AnimatedImageWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 20), () {
      Get.back();
    });

    _controller = AnimationController(
      duration: const Duration(seconds: 11),
      vsync: this,
    );

    _fadeAnimation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 3),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 5),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 3),
    ]).animate(_controller);

    _rotationAnimation = Tween(begin: 0.0, end: 2 * pi * 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _fadeAnimation.value,
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationY(_rotationAnimation.value),
              child: child,
            ),
          );
        },
        child: ImageView(
          src: widget.imageUrl,
          width: 80,
          height: 80,
        ),
      ),
    );
  }
}
