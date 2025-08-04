import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/env/environment_service.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/community/community_info_model.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';

class CommunityInfoCell extends StatelessWidget {
  const CommunityInfoCell({
    super.key,
    required this.model,
    required this.pictures,
    required this.community,
  });

  final CommunityInfoModel model;
  final CommunityModel community;
  final List<String> pictures;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: model.dataType == 0
          ? Text(
              model.text ?? '',
              style: TextStyle(
                color: COLOR.color_919192,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ).marginOnly(bottom: 12.w)
          : model.dataType == 1
              ? ImageView(
                  src: model.image ?? '',
                  fit: BoxFit.contain,
                  clipWidth: 480,
                  borderRadius: Styles.borderRadius.m,
                ).marginOnly(bottom: 12.w).onOpaqueTap(() {
                  Get.toImageViewer(pictures);
                })
              : Stack(
                  children: <Widget>[
                    ImageView(
                      src: model.video?.coverImg ?? '',
                      width: double.infinity,
                      height: 195.w,
                      borderRadius: Styles.borderRadius.s,
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      right: 0,
                      bottom: 0,
                      child: Center(
                        child: Image.asset(
                          AppImagePath.community_video_play,
                          width: 40.w,
                          height: 40.w,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Text(
                        Utils.secondsToTime(community.video?.playTime ?? 0),
                        style: TextStyle(
                          fontSize: 12.w,
                          color: COLOR.white,
                        ),
                      ).marginOnly(right: 8.w, bottom: 8.w),
                    ),
                  ],
                ).marginOnly(bottom: 12.w).onOpaqueTap(() {
                  if (model.video == null) return;
                  final video = model.video!;
                  final ww = video.width ?? 0;
                  final w = ww == 0 ? Get.width : ww;

                  final hh = video.height ?? 0;
                  final h = hh == 0 ? Get.height : hh;
                  final asp = w / h;
                  final playPath = Environment.buildAuthPlayUrlString(
                      videoUrl: video.videoUrl, authKey: video.authKey);
                  Get.toPlayerByURL(url: playPath);
                }),
    ).marginOnly(left: 12.w, right: 12.w);
  }
}
