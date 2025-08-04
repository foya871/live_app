import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/model/community/community_video_model.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/views/community/community_page_controller.dart';

class CommunityPictureCell extends StatelessWidget {
  CommunityPictureCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;
  final controller = Get.find<CommunityPageController>();
  var videoBean = CommunityVideoModel.fromJson({});
  late List<String> images = [];
  late bool hasVideo = false;
  late String videoCoverImg = '';
  late int imageNum = 0;

  void setPicture(BuildContext context) {
    if (model.contents != null) {
      for (int i = 0; i < model.contents!.length; i++) {
        if (model.contents![i].type == 1 &&
            (model.contents![i].images?.isNotEmpty ?? false)) {
          for (int j = 0; j < model.contents![i].images!.length; j++) {
            images.add(model.contents![i].images![j]);
          }
        } else if (model.contents![i].type == 2) {
          if (model.contents![i].video != null) {
            videoBean = model.contents![i].video!;
            hasVideo = true;
            videoCoverImg = videoBean.coverImg ?? '';
          }
        }
      }
    }

    if (images.length > 4) {
      imageNum = images.length - 4;
      images = images.sublist(0, 4);
    }
  }

  @override
  Widget build(BuildContext context) {
    setPicture(context);
    return hasVideo
        ? ((videoBean.width ?? 0) > (videoBean.height ?? 0))
            ? Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  ImageView(
                    src: videoCoverImg,
                    width: (ScreenUtil().screenWidth - 24.w),
                    height: 190.w,
                    borderRadius: Styles.borderRadius.m,
                  ),
                  Center(
                    child: Image.asset(
                      AppImagePath.community_video_play,
                      width: 46.w,
                      height: 46.w,
                    ),
                  ),
                ],
              ).marginOnly(top: 8.w)
            : Stack(
                alignment: Alignment.centerLeft,
                children: <Widget>[
                  ImageView(
                    src: videoCoverImg,
                    width: ((ScreenUtil().screenWidth - 30.w) / 2),
                    height: 214.w,
                    borderRadius: Styles.borderRadius.m,
                  ),
                  Positioned(
                    left: 56,
                    child: Center(
                      child: Image.asset(
                        AppImagePath.community_video_play,
                        width: 46.w,
                        height: 46.w,
                      ),
                    ),
                  ),
                ],
              ).marginOnly(top: 8.w)
        : images.isNotEmpty
            ? images.length == 1
                ? ImageView(
                    src: images[0],
                    width: (ScreenUtil().screenWidth - 24.w),
                    height: 190.w,
                    borderRadius: Styles.borderRadius.m,
                  ).marginOnly(top: 8.w)
                : images.length == 2
                    ? Wrap(
                            spacing: 6.w,
                            children: images.asMap().entries.map((e) {
                              return ImageView(
                                src: e.value,
                                width: (ScreenUtil().screenWidth - 30.w) / 2,
                                height: 165.w,
                                borderRadius: Styles.borderRadius.m,
                              );
                            }).toList())
                        .marginOnly(top: 8.w)
                    : images.length == 3
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              ImageView(
                                src: images[0],
                                width: (ScreenUtil().screenWidth - 30.w) / 2,
                                height: 214.w,
                                borderRadius: Styles.borderRadius.m,
                              ),
                              Column(
                                children: <Widget>[
                                  ImageView(
                                    src: images[1],
                                    width:
                                        (ScreenUtil().screenWidth - 30.w) / 2,
                                    height: 104.w,
                                    borderRadius: Styles.borderRadius.m,
                                  ),
                                  ImageView(
                                    src: images[2],
                                    width:
                                        (ScreenUtil().screenWidth - 30.w) / 2,
                                    height: 104.w,
                                    borderRadius: Styles.borderRadius.m,
                                  ).marginOnly(top: 6.w),
                                ],
                              ).marginOnly(left: 6.w),
                            ],
                          ).marginOnly(top: 8.w)
                        : Wrap(
                                spacing: 6.w,
                                runSpacing: 6.w,
                                children: images.asMap().entries.map((e) {
                                  return Stack(
                                    children: <Widget>[
                                      ImageView(
                                        src: e.value,
                                        width:
                                            (ScreenUtil().screenWidth - 30.w) /
                                                2,
                                        height: 98.w,
                                        borderRadius: Styles.borderRadius.xs,
                                      ),
                                      if (e.key == images.length - 1 &&
                                          imageNum > 0)
                                        Positioned(
                                          right: 5,
                                          bottom: 5,
                                          child: Container(
                                            width: 28.w,
                                            height: 16.w,
                                            decoration: BoxDecoration(
                                              color: COLOR.translucent_50,
                                              borderRadius:
                                                  BorderRadius.circular(2.w),
                                            ),
                                            child: Center(
                                              child: Text(
                                                '+$imageNum',
                                                style: TextStyle(
                                                  color: COLOR.white,
                                                  fontSize: 12.w,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                }).toList())
                            .marginOnly(top: 8.w)
            : const SizedBox.shrink();
  }
}
