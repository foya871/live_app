import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/env/environment_service.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/planet/dynamic_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/widget_utils.dart';

import '../../../utils/ad_jump.dart';
import '../../../utils/utils.dart';
import '../../community/record/audio_player_screen.dart';
import 'post_detail_logic.dart';

class PostDetailPage extends StatelessWidget {
  PostDetailPage({super.key});

  double? screenWidth;

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;

    return GetBuilder<PostDetailLogic>(
        init: PostDetailLogic(),
        builder: (logic) {
          return Scaffold(
            appBar: WidgetUtils.buildAppBar("正文", actions: [
              GestureDetector(
                onTap: () => logic.dynamicLike(context),
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 15.w, vertical: 3.w),
                  decoration: BoxDecoration(
                      color: AppColor.color_F0F0F0,
                      borderRadius: BorderRadius.circular(15.r)),
                  child: Image.asset(
                    logic.detail?.like == true
                        ? AppImagePath.planet_ic_collected
                        : AppImagePath.planet_ic_collect,
                    width: 20.w,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
            ]),
            body: KeyboardDismissOnTap(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        margin: EdgeInsets.all(12.r),
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                logic.detail?.title ?? '',
                                style: TextStyle(
                                    fontSize: 22.w,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.color_474747),
                              ),
                            ),
                            SizedBox(height: 12.w),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "发布人：${logic.detail?.nickName ?? ''}",
                                  style: TextStyle(
                                      fontSize: 12.w,
                                      color: AppColor.color_919192),
                                ).onTap(() {
                                  Get.toUserMainHome(logic.detail?.userId ?? 0);
                                }),
                                Text(
                                  Utils.dateFmt(
                                    logic.detail?.checkAt ?? '',
                                  ),
                                  style: TextStyle(
                                      fontSize: 12.w,
                                      color: AppColor.color_919192),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.w),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                logic.detail?.subtitle ?? '',
                                style: TextStyle(
                                    fontSize: 16.w,
                                    color: AppColor.color_666666),
                              ),
                            ),
                            Align(
                              alignment: Alignment.center,
                              child: buildContents(
                                logic.detail?.contents,
                                logic,
                                canWatch: logic.detail?.canWatch,
                              ),
                            ),
                            20.verticalSpaceFromWidth,
                            if (logic.detail?.dynamicMark != 0)
                              Stack(
                                children: [
                                  SizedBox(
                                    width: 15.r *
                                            (logic.detail?.viewersLogo
                                                    ?.length ??
                                                0) +
                                        3.w,
                                    height: 18.w,
                                  ),
                                  ...logic.detail?.viewersLogo
                                          ?.asMap()
                                          .entries
                                          .map((value) {
                                        return buildAvatar(
                                            value.key, value.value);
                                      }) ??
                                      [],
                                ],
                              ),
                            // SizedBox(height: 8.w),
                            // if ((logic.detail?.dynamicMark ?? 0) > 0)
                            //   Text.rich(TextSpan(
                            //       style: TextStyle(
                            //           fontSize: 12.w,
                            //           color: AppColor.color_919192),
                            //       children: [
                            //         const TextSpan(text: "-----已有"),
                            //         TextSpan(
                            //             text:
                            //                 "${logic.detail?.viewersNum ?? 0}",
                            //             style: TextStyle(
                            //                 fontSize: 12.w,
                            //                 color: AppColor.color_27d4d0)),
                            //         const TextSpan(text: "人付费查看文章-----"),
                            //       ])),
                            // if ((logic.detail?.dynamicMark ?? 0) > 0)
                            15.verticalSpaceFromWidth,
                            Center(
                              child: (isEmpty(logic.detail?.dynamicId) ||
                                      logic.detail?.canWatch == true)
                                  ? const SizedBox.shrink()
                                  : WidgetUtils.buildButton(
                                      logic.detail?.dynamicMark == 1
                                          ? '开通VIP查看'
                                          : "${logic.detail?.price ?? 0}金币购买",
                                      width: 282.w,
                                      height: 38.h,
                                      fontSize: 14.w,
                                      textColor: AppColor.white,
                                      decoration: BoxDecoration(
                                        color: AppColor.color_ff7e5d,
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                      ),
                                      onTap: () =>
                                          logic.dynamicWatch(logic.detail!),
                                    ),
                            ),
                            Container(child: _buildCommentBottom(logic)),
                            15.verticalSpaceFromWidth,
                            Center(
                                child: (isEmpty(logic.detail?.dynamicId) ||
                                        logic.detail?.canWatch == true ||
                                        !logic.showNext.value)
                                    ? const SizedBox.shrink()
                                    : Row(
                                        spacing: 16.w,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          AppBgView(
                                            text: "上一篇",
                                            textStyle: TextStyle(
                                              color: COLOR.color_27d4d0,
                                              fontSize: 14.w,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            width: 133.w,
                                            height: 38.w,
                                            border: Border.all(
                                                color: COLOR.color_27d4d0,
                                                width: 1.w),
                                            borderRadius:
                                                BorderRadius.circular(38.w),
                                            onTap: () {
                                              logic.toProvious();
                                            },
                                          ),
                                          AppBgView(
                                            text: "下一篇",
                                            textStyle: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14.w,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            width: 133.w,
                                            height: 38.w,
                                            backgroundColor: COLOR.color_27d4d0,
                                            borderRadius:
                                                BorderRadius.circular(38.w),
                                            onTap: () {
                                              logic.toNext();
                                            },
                                          ),
                                        ],
                                      )),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    color: AppColor.color_f4f4f4,
                    width: 1.sw,
                    padding: GetPlatform.isIOS
                        ? EdgeInsets.only(bottom: 20.h, top: 10.h)
                        : EdgeInsets.symmetric(vertical: 10.h),
                    child: Row(
                      children: [
                        SizedBox(width: 12.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              DialogUtils.showPostCommentDialog(
                                  logic.dynamicId);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              height: 38.h,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 11.w,
                                  ),
                                  Image.asset(
                                    AppImagePath.planet_ic_post_talk,
                                    width: 29.w,
                                  ),
                                  Expanded(
                                    child: WidgetUtils.buildTextField(
                                        null,
                                        38.h,
                                        12.w,
                                        AppColor.color_333333,
                                        "绝世好帖，给你点赞",
                                        hintColor: AppColor.color_b9b9b9,
                                        inputType: TextInputType.text,
                                        enabled: false,
                                        textInputAction: TextInputAction.send,
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(200)
                                        ]),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => logic.dynamicLike(context),
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  logic.detail?.like == true
                                      ? AppImagePath.planet_ic_collected
                                      : AppImagePath.planet_ic_collect,
                                  width: 24.w,
                                ),
                                Text(
                                  Utils.numFmt(logic.detail?.fakeLikes ?? 0),
                                  style: TextStyle(
                                      fontSize: 12.w,
                                      color: AppColor.color_b9b9b9),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => DialogUtils.showPostCommentDialog(
                              logic.dynamicId),
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  AppImagePath.planet_ic_post_comment,
                                  width: 24.w,
                                ),
                                Text(
                                  "${logic.detail?.commentNum ?? 0}",
                                  style: TextStyle(
                                      fontSize: 12.w,
                                      color: AppColor.color_b9b9b9),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 12.w),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                AppImagePath.planet_ic_post_forward,
                                width: 24.w,
                              ),
                              Text(
                                "分享",
                                style: TextStyle(
                                    fontSize: 12.w,
                                    color: AppColor.color_b9b9b9),
                              ),
                            ],
                          ),
                        ).onTap(() => Get.toShare()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  _buildCommentBottom(PostDetailLogic logic) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Divider(
          color: COLOR.color_F0F0F0,
          thickness: 1.w,
          height: 0.w,
        ),
        Text(
          '评论（${logic.detail?.commentNum ?? 0}）',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
        ).marginOnly(top: 20.w),
        logic.ads.isNotEmpty
            ? Wrap(
                    spacing: 12.w,
                    runSpacing: 12.w,
                    children: logic.ads.asMap().entries.map((e) {
                      var model = e.value;
                      return Column(
                        children: <Widget>[
                          ImageView(
                            src: model.adImage ?? '',
                            width: 55.w,
                            height: 55.w,
                            borderRadius: Styles.borderRadius.l,
                          ),
                          Text(
                            model.adName!.length > 4
                                ? '${model.adName!.substring(0, 4)}...'
                                : model.adName ?? '',
                            style: TextStyle(
                              color: COLOR.black,
                              fontSize: 14.w,
                            ),
                            maxLines: 1,
                          ).marginOnly(top: 5.w),
                        ],
                      ).onOpaqueTap(() {
                        kAdjump(model, model.adId);
                      });
                    }).toList())
                .marginOnly(top: 12.w)
            : const SizedBox.shrink(),
      ],
    ).marginOnly(left: 12.w, right: 12.w);
  }

  Widget buildAvatar(int index, String value) {
    return Positioned(
      left: 15.r * index,
      child: ImageView(
        src: AppImagePath.planet_ic_activity,
        width: 18.w,
        height: 18.w,
      ),
    );
  }

  Widget buildContents(List<Contents>? contents, PostDetailLogic logic,
      {bool? canWatch = true}) {
    if (contents?.isEmpty == true || contents == null) {
      return const SizedBox.shrink();
    }
    List<Contents> items = contents!;
    if (canWatch == false) {
      items = items.sublist(0, 1);
    }

    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: items.map((ele) {
          ///动态类型:0-普通 1-图片 2-视频 3-音频 4-文本加粗
          switch (ele.type) {
            case 0:
              return Text(
                ele.text ?? '',
                style: TextStyle(fontSize: 14.w, color: AppColor.color_919192),
              ).marginOnly(top: 10.h);
            case 1:
              var imgs = ele.images ?? [];
              if (imgs.isEmpty) return const SizedBox.shrink();
              if (canWatch == false) imgs = imgs.sublist(0, 1);
              return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: imgs.map((img) {
                    return ImageView(
                      src: img,
                      height: 222.h,
                      width: screenWidth,
                      borderRadius: BorderRadius.circular(12.r),
                    ).onTap(() {
                      ///
                      final items = logic.imgs;
                      final index = items.indexOf(img);
                      Get.toImageViewer(items, currentIndex: index);
                    }).marginOnly(top: 10.h);
                  }).toList());
            case 2:
              if (isEmpty(ele.video?.id)) return Container();
              return GestureDetector(
                onTap: () {
                  ///播放地址
                  if (ele.video == null) return;
                  final video = ele.video!;
                  if (video.videoUrl == null) return;
                  final playPath = Environment.buildAuthPlayUrlString(
                    videoUrl: video.videoUrl ?? '',
                    authKey: video.authKey ?? '',
                    id: video.cdnRes?.id ?? '',
                  );
                  Get.toPlayerByURL(url: playPath);
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ImageView(
                      src: ele.video?.coverImg ?? '',
                      width: double.infinity,
                      height: 190.h,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    GestureDetector(
                      child: Image.asset(
                        AppImagePath.planet_ic_video_play,
                        width: 46.w,
                      ),
                    ),
                  ],
                ),
              ).marginOnly(top: 10.h);
            case 3:
              if (isEmpty(ele.audio?.id)) return Container();
              return AudioPlayerScreen(
                audioUrl: ele.audio?.audioUrl ?? '',
                second: "${ele.audio?.playTime ?? 0}s",
              ).marginOnly(top: 10.h);
            case 4:
              return Text(
                ele.text ?? '',
                style: TextStyle(
                    fontSize: 14.w,
                    color: AppColor.color_919192,
                    fontWeight: FontWeight.w500),
              ).marginOnly(top: 10.h);
            default:
              return Container();
          }
        }).toList());
  }
}
