import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/ad_banner/ad_card_banner.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/rich_text_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/components/upload/upload_enum.dart';
import 'package:live_app/components/upload/upload_image_video_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/planet/video_detail/views/av_player_loading.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../../components/diolog/dialog.dart';
import '../../../../../utils/color.dart';
import 'video_removal_clothes_page_controller.dart';
import 'package:live_app/views/planet/video_detail/views/media_kit_custom_controls.dart'
    as custom;

class VideoRemovalClothesPage
    extends GetView<VideoRemovalClothesPageController> {
  const VideoRemovalClothesPage({super.key});

  ///web上推出全屏后的自动播放
  void _autoPlay(BuildContext context) {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        controller.player?.play();
        timer.cancel();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          14.verticalSpace,
          const AdCardBanner(address: AdPlaceNameEnum.INDEXBANNER),
          12.verticalSpace,

          ///剩余次数
          Obx(() => AppBgView(
                height: 22.w,
                backgroundColor: AppColor.color_E9FEFE,
                text:
                    "当前剩余视频去衣次数:${controller.userService.user.aiVideoMoveClothesNum ?? 0}",
                textColor: AppColor.color_27d4d0,
                textSize: 12.w,
              )),
          12.verticalSpace,

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UploadImageVideoView(
                width: double.infinity,
                height: 179.w,
                defaultAddImage: AppImagePath.ai_upload_add_bg,
                type: UploadType.video,
                maxLength: 1,
                // videoFormat: const ['mp4'],
                isUploadImmediately: false,
                // onAddTap: (){
                //   showToast('AI升级维护中');
                // },
                onCheckCallback: (type, images, video) {
                  if (video.isNotEmpty) {
                    controller.videoBytes = video.first.item1;
                    controller.file = video.first.item2;
                    controller.progress.value = 0.5;
                  } else {
                    controller.videoBytes = null;
                    controller.file = null;
                    controller.progress.value = 0.12;
                  }
                },
              ),
              10.verticalSpace,
              RichTextView(
                text: "视频不可超过20秒，上传间隔时间为60秒",
                style: TextStyle(color: AppColor.color_979797, fontSize: 12.w),
                specifyTexts: const ["20秒", "60"],
                highlightStyle: const TextStyle(color: AppColor.color_27d4d0),
              ),
              SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 5.w,
                    activeTrackColor: AppColor.color_27d4d0,
                    inactiveTrackColor: AppColor.color_EEEEEE,
                    thumbColor: AppColor.color_27d4d0,
                    overlayColor: Colors.cyan.withOpacity(0.2),
                  ),
                  child: Obx(() => Slider(
                        value: controller.progress.value,
                        min: 0.0,
                        max: 1,
                        onChanged: (value) {},
                      ))),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Obx(() => _buildTipTextView(
                        '选择视频', controller.progress.value >= 0.12)),
                  ),
                  Expanded(
                    flex: 1,
                    child: Obx(() => _buildTipTextView(
                        '确认并上传', controller.progress.value >= 0.5)),
                  ),
                  Expanded(
                    flex: 1,
                    child: Obx(() => _buildTipTextView(
                        '一键去衣', controller.progress.value >= 0.9)),
                  ),
                ],
              ),
              20.verticalSpace,
              AppBgView(
                height: 42.w,
                radius: 21.w,
                imagePath: AppImagePath.app_default_button_bg,
                text: "上传",
                textColor: AppColor.white,
                textSize: 15.w,
                onTap: () => controller.uploadMake(),
              ),
              20.verticalSpace,
              _buildTips(),
            ],
          ).paddingHorizontal(12.w),
        ],
      ),
    );
  }

  _buildTipTextView(String title, bool isProgress) {
    return TextView(
      text: title,
      color: isProgress ? AppColor.color_27d4d0 : AppColor.color_979797,
      fontSize: 12.w,
      textAlign: TextAlign.center,
    );
  }

  _buildPlayer() {
    final context = Get.context!;
    final videoH = 180.w;
    const themColor = COLOR.chatPrimary;

    const themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
    );
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );
    return Video(
      key: const Key('c-video-player'),
      controller: controller.playerVC!,
      filterQuality: FilterQuality.none,
      controls: (__) => Stack(
        children: [controls],
      ),
      onEnterFullscreen: () async {
        _autoPlay(context);
      },
      onExitFullscreen: () async {
        _autoPlay(context);
      },
    );
  }

  ///注意事项及示例
  _buildTips() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: "注意事项：",
          color: AppColor.color_333333,
          fontSize: 14.w,
          textHeight: 2.0,
        ),
        TextView(
          text: "1.仅支持20秒内的视频制作\n"
              "2.图片不能过于模糊，否则会出现失败或影响效果\n"
              "3.不足10秒按照十秒来算，每秒8金币",
          color: AppColor.color_979797,
          fontSize: 12.w,
          textHeight: 2.0,
        ),
        10.verticalSpace,
        Obx(() {
          final visible = controller.showPlayBox.value;
          if (!visible) return const SizedBox.shrink();
          return TextView(
            text: "效果视频",
            color: AppColor.color_333333,
            fontSize: 14.w,
            textHeight: 2.0,
          );
        }),
        10.verticalSpace,
        Obx(() {
          final visible = controller.showPlayBox.value;
          if (!visible) return const SizedBox.shrink();
          return VisibilityDetector(
            key: const Key('ai_video_key'),
            onVisibilityChanged: (info) {
              if (info.visibleFraction == 0.0) {
                final isLive =
                    Get.isRegistered<VideoRemovalClothesPageController>() ||
                        Get.isPrepared<VideoRemovalClothesPageController>();
                if (isLive) {
                  controller.player?.pause();
                }
              }
            },
            child: Container(
              width: double.infinity,
              height: 180.w,
              clipBehavior: Clip.hardEdge,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
              child: Stack(
                children: [
                  Positioned.fill(
                      child: controller.player == null
                          ? const AvPlayerLoading()
                          : _buildPlayer()),
                  Positioned(
                    top: 10.w,
                    right: 10.w,
                    child: Image.asset(
                      AppImagePath.ai_cancel,
                      width: 22.w,
                      height: 22.w,
                    ).onTap(() {
                      controller.showPlayBox.value = false;
                      controller.update();
                    }),
                  )
                  // Positioned(
                  //   left: (Get.width - 24.w - 50.w) / 2.0,
                  //   top: 65.w,
                  //   child: Image.asset(
                  //     AppImagePath.ai_play_btn,
                  //     width: 50.w,
                  //     height: 50.w,
                  //   ).onTap(() => controller.player?.play()),
                  // )
                ],
              ),
            ),
          );
        }),
        Obx(() {
          final visible = controller.showPlayBox.value;
          if (visible) return SizedBox(height: 25.w);
          return const SizedBox.shrink();
        })
      ],
    ).paddingHorizontal(12.w);
  }
}
