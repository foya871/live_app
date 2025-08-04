import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/ad_banner/ad_view_Indicator.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/video_base_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';

import '../../../assets/app_color.dart';
import 'video_detail_logic.dart';
import 'video_progress_download_button.dart';

class VideoIntroView extends StatelessWidget {
  VideoIntroView({super.key});

  final logic = Get.find<VideoDetailLogic>();

  Widget _buildBottomBar() {
    return Container(
      height: 60.w,
      decoration: const BoxDecoration(color: Color(0xfff4f4f4)),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 38.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(19.w),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImagePath.planet_ic_post_talk,
                    width: 30.w,
                    height: 30.w,
                  ).marginRight(5.w),
                  TextView(
                    text: "绝世好帖，给你点赞",
                    color: const Color(0xffb9b9b9),
                    fontSize: 12.w,
                  ),
                ],
              ),
            ).onTap(() => logic.state.tabController.animateTo(1)),
          ),
          5.horizontalSpace,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() => Image.asset(
                    logic.video.value.like == true
                        ? AppImagePath.planet_ic_collected
                        : AppImagePath.planet_ic_collect,
                    width: 18.w,
                    height: 18.w,
                  )),
              2.verticalSpace,
              Obx(
                () => TextView(
                  text: Utils.numFmt(logic.video.value.fakeLikes ?? 0),
                  color: const Color(0xffb9b9b9),
                  fontSize: 12.w,
                ),
              )
            ],
          ).onTap(() => logic.toggleLikeVideo()),
          30.horizontalSpace,
          Obx(
            () => VideoProgressDownloadButton(
              detail: logic.video.value,
              buyTap: () => logic.buyAction(),
            ),
          ),
          30.horizontalSpace,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImagePath.planet_ic_post_forward,
                width: 18.w,
                height: 18.w,
              ),
              2.verticalSpace,
              TextView(
                text: '分享',
                color: const Color(0xffb9b9b9),
                fontSize: 12.w,
              )
            ],
          ).onTap(() => Get.toShare()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SizedBox(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding:
                        EdgeInsets.only(left: 12.w, right: 12.w, top: 12.h),
                    alignment: Alignment.centerLeft,
                    child: Obx(
                      () => Text(
                        logic.video.value.title ?? '',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            fontSize: 15.w, color: AppColor.color_333333),
                      ),
                    ),
                  ),
                  Obx(() => Container(
                        padding:
                            EdgeInsets.only(left: 12.w, right: 12.w, top: 10.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "视频时长：${Utils.secondsToTime(logic.video.value.playTime ?? 0)}",
                              style: TextStyle(
                                  fontSize: 12.w, color: AppColor.color_919192),
                            ),
                            Text(
                              Utils.formatTime(
                                  logic.video.value.createdAt ?? ''),
                              style: TextStyle(
                                  fontSize: 12.w, color: AppColor.color_919192),
                            ),
                          ],
                        ),
                      )),
                  Obx(
                    () {
                      if (isEmpty(logic.video.value.tagTitles)) {
                        return const SizedBox.shrink();
                      }
                      return Container(
                        padding:
                            EdgeInsets.only(left: 12.w, right: 12.w, top: 10.h),
                        alignment: Alignment.centerLeft,
                        child: Wrap(
                          spacing: 10.w,
                          runSpacing: 10.w,
                          children: logic.video.value.tagTitles!
                              .map((e) => Text(
                                    "#$e",
                                    style: TextStyle(
                                        fontSize: 11.w,
                                        color: AppColor.color_27d4d0),
                                  ).onTap(() {
                                    Get.toNamed(Routes.tagVideo, arguments: e);
                                  }))
                              .toList(),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 15.h),

                  ///banner
                  Obx(() {
                    if (logic.ads.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return AdViewIndicator(items: logic.ads)
                        .paddingHorizontal(12.w);
                  }),
                  Obx(
                    () => logic.guessLikeItems.isEmpty
                        ? const SizedBox.shrink()
                        : Container(
                            padding: EdgeInsets.only(
                                left: 12.w, right: 12.w, top: 20.h),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "同类推荐",
                              style: TextStyle(
                                  fontSize: 16.w,
                                  color: AppColor.color_282828,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                  ),
                  Obx(() {
                    return Column(
                      children: logic.guessLikeItems
                          .map((e) => buildRecommendVideo(e))
                          .toList(),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
        _buildBottomBar(),
        10.verticalSpaceFromWidth,
      ],
    );
  }

  ///cell
  Widget buildRecommendVideo(VideoBaseModel model) {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Stack(
            alignment: Alignment.center,
            children: [
              ImageView(
                src: model.hCover,
                width: double.infinity,
                height: 190.h,
                borderRadius: BorderRadius.circular(8.r),
              ),
              Image.asset(
                AppImagePath.planet_ic_video_play,
                width: 46.w,
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 10.h),
          alignment: Alignment.centerLeft,
          child: Text(
            model.title ?? '',
            style: TextStyle(
                fontSize: 14.w,
                color: AppColor.color_919192,
                fontWeight: FontWeight.w400),
          ),
        )
      ],
    ).onTap(() => logic.fetchVideoDetailById(model.videoId ?? 0));
  }
}
