import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/widget_utils.dart';
import 'package:live_app/views/planet/video_detail/video_comment_view.dart';
import 'package:live_app/views/planet/video_detail/video_intro_view.dart';
import 'package:live_app/views/planet/video_detail/views/av_player_loading.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../../utils/enum.dart';
import "views/media_kit_custom_controls.dart" as custom;
import 'video_detail_logic.dart';
import 'video_detail_state.dart';

class VideoDetailPage extends StatefulWidget {
  const VideoDetailPage({super.key});

  @override
  State<VideoDetailPage> createState() => _VideoDetailPageState();
}

class _VideoDetailPageState extends State<VideoDetailPage> {
  final VideoDetailLogic logic = Get.put(VideoDetailLogic());
  final VideoDetailState state = Get.find<VideoDetailLogic>().state;
  double get videoH => 203.w;

  @override
  void dispose() {
    logic.dispose();
    logic.player?.dispose();
    Get.delete<VideoDetailLogic>();
    super.dispose();
  }

  Widget _buildPlayView() {
    final videoH = this.videoH;
    const themColor = COLOR.playerThemColor;
    final key = Key('${logic.video.value.videoId ?? 0}');
    final themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
      bufferingIndicatorBuilder: (_) => const AvPlayerLoading(),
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

    final h = MediaQuery.of(context).size.height;
    return Video(
      width: double.infinity,
      height: isFullscreen(context) ? h : videoH,
      key: key,
      controller: logic.playerVC!,
      controls: (videoState) => controls,
      onEnterFullscreen: () async {
        // _autoplayAction(_, context);
      },
      onExitFullscreen: () async {
        // _autoplayAction(_, context);
      },
    );
  }

  Widget _buildPlayerBox() {
    return Obx(() {
      if (!logic.playerInitialized.value || logic.player == null) {
        return SizedBox(
          width: 1.sw,
          height: 230.w,
          child: const AvPlayerLoading(),
        );
      }
      return Container(
        width: 1.sw,
        height: 203.w,
        color: AppColor.black,
        child: Stack(
          children: [
            _buildPlayView(),
          ],
        ),
      );
    });
  }

  ///权限
  Widget buildPermissionUI() {
    return Obx(() {
      if (isEmpty(logic.video.value.videoId)) return const SizedBox.shrink();
      if (logic.video.value.canWatch == true) return const SizedBox.shrink();
      final isPay =
          logic.video.value.reasonType == VideoReasonTypeValueEnum.NeedPay;
      final bgImg =
          isPay ? AppImagePath.player_pay_bg : AppImagePath.player_vip_bg;
      final price = logic.video.value.price ?? 0.0;
      final txt = isPay ? '$price金币观看完整版' : '开通会员观看完整版';
      return Container(
        width: Get.width,
        height: 42.w,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
            image: DecorationImage(
          image: AssetImage(bgImg),
          fit: BoxFit.fill,
        )),
        child: TextView(
          text: txt,
          color: isPay ? const Color(0xff500000) : const Color(0xffffd199),
          fontSize: 14.w,
          fontWeight: FontWeight.bold,
        ).marginLeft(25.w),
      ).onTap(() {
        if (isPay) {
          logic.buyAction();
          return;
        }
        Get.toVip();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('${logic.video.value.videoId ?? 0}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 0.0) {
          ///离开了
          final isLive = Get.isRegistered<VideoDetailLogic>() ||
              Get.isPrepared<VideoDetailLogic>();
          if (isLive) {
            logic.player?.pause();
          }
        }
      },
      child: Scaffold(
        appBar: WidgetUtils.buildAppBar("视频"),
        body: Column(
          children: [
            _buildPlayerBox(),
            SizedBox(height: 1.h, width: 1.sw),
            buildPermissionUI(),
            SizedBox(
              width: 1.sw,
              height: 60.h,
              child: Obx(() {
                return TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  labelStyle: TextStyle(
                      fontSize: 14.w,
                      color: AppColor.color_27d4d0,
                      fontWeight: FontWeight.w500),
                  unselectedLabelStyle: TextStyle(
                      fontSize: 14.w,
                      color: AppColor.color_666666,
                      fontWeight: FontWeight.w500),
                  tabs: state.tabs.map((tab) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Text(tab),
                    );
                  }).toList(),
                  controller: state.tabController,
                  indicatorColor: AppColor.color_27d4d0,
                  dividerColor: AppColor.color_F0F0F0,
                );
              }),
            ),
            Expanded(
              child: TabBarView(
                controller: state.tabController,
                children: [
                  VideoIntroView(),
                  VideoCommentView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
