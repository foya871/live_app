import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/record/audio_player_screen_controller.dart';

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({
    super.key,
    required this.audioUrl,
    required this.second,
  });

  final String audioUrl;
  final String second;

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late AudioPlayerScreenController controller;
  late AnimationController animationController;

  @override
  void initState() {
    super.initState();
    controller = Get.find<AudioPlayerScreenController>();
    animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    WidgetsBinding.instance.addObserver(this);

    // 监听 GetX 的路由变化
    ever(Get.currentRoute.obs, (route) {
      _stopAudioAndAnimation();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopAudioAndAnimation();
    animationController.dispose();
    super.dispose();
  }

  /// **App 进入后台 / 页面跳转时自动停止播放**
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _stopAudioAndAnimation();
    }
  }

  /// **停止音频 & 动画**
  void _stopAudioAndAnimation() {
    if (controller.isPlaying.value) {
      controller.stopAudio();
      animationController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: COLOR.color_27d4d0,
        borderRadius: BorderRadius.circular(20.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Obx(() {
            bool isPlaying =
                controller.currentAudioUrl.value == widget.audioUrl &&
                    controller.isPlaying.value;
            return Row(
              children: <Widget>[
                Image.asset(
                  isPlaying
                      ? AppImagePath.community_voice_play_pause
                      : AppImagePath.community_voice_play,
                  width: 28.w,
                  height: 28.w,
                ),
                AnimatedBuilder(
                  animation: animationController,
                  builder: (context, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(14, (index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 2.w),
                          width: 4.w,
                          height: isPlaying
                              ? 12 +
                                  12 *
                                      sin(animationController.value * pi +
                                          (index * pi / 4))
                              : 12,
                          decoration: BoxDecoration(
                            color: COLOR.white,
                            borderRadius: BorderRadius.circular(2.w),
                          ),
                        );
                      }),
                    );
                  },
                ).marginOnly(left: 7.w),
              ],
            );
          }),
          Text(
            widget.second,
            style: TextStyle(
              color: COLOR.white,
              fontSize: 18.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ).marginOnly(left: 15.w, right: 15.w).onOpaqueTap(() {
        if (controller.currentAudioUrl.value == widget.audioUrl &&
            controller.isPlaying.value) {
          _stopAudioAndAnimation();
        } else {
          controller.playAudio(widget.audioUrl);
          animationController.repeat(reverse: true);
        }
      }),
    );
  }
}
