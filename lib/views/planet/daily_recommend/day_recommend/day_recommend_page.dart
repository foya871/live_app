import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/ad_banner/ad_banner.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/widget_utils.dart';
import 'package:live_app/views/planet/widget/post_cell.dart';
import 'package:live_app/views/planet/widget/recommend_community_cell.dart';
import 'package:live_app/views/planet/widget/recommend_video_cell.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../assets/app_color.dart';
import '../../../../model/planet/dynamic_source_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../../utils/enum.dart';
import 'day_recommend_logic.dart';
import 'day_recommend_state.dart';

class DayRecommendPage extends StatefulWidget {
  const DayRecommendPage({Key? key}) : super(key: key);

  @override
  State<DayRecommendPage> createState() => _DayRecommendPageState();
}

class _DayRecommendPageState extends State<DayRecommendPage> {
  final DayRecommendLogic logic = Get.put(DayRecommendLogic());
  final DayRecommendState state = Get.find<DayRecommendLogic>().state;

  @override
  void dispose() {
    Get.delete<DayRecommendLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildRxAppBar(
        state.title,
        //     actions: [
        //   GestureDetector(
        //     onTap: () => DialogUtils.showPlanetFilterBottomSheet(),
        //     child: Container(
        //       decoration: BoxDecoration(
        //         borderRadius: BorderRadius.circular(10.r),
        //         color: AppColor.color_F0F0F0,
        //       ),
        //       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
        //       child: Row(
        //         children: [
        //           Image.asset(
        //             AppImagePath.planet_ic_post_filter,
        //             width: 10.w,
        //           ),
        //           SizedBox(
        //             width: 3.w,
        //           ),
        //           Text(
        //             "筛选",
        //             style: TextStyle(fontSize: 12.w, color: AppColor.black),
        //           ),
        //         ],
        //       ),
        //     ),
        //   ),
        //   SizedBox(
        //     width: 12.w,
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildPostHeader(),
            SizedBox(
              height: 20.h,
            ),
            GestureDetector(
              onTap: () => state.isCollapse.value = !state.isCollapse.value,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() {
                    return Text(
                      "Vol.${state.detail.value.periodsNum ?? 0}",
                      style: TextStyle(
                          fontSize: 16.w, color: AppColor.color_282828),
                    );
                  }),
                  SizedBox(
                    width: 3.w,
                  ),
                  Obx(() {
                    return Image.asset(
                      state.isCollapse.value
                          ? AppImagePath.planet_ic_arrow_up
                          : AppImagePath.planet_ic_arrow_down,
                      width: 13.w,
                    );
                  }),
                ],
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Obx(() {
              return state.isCollapse.value
                  ? buildCollapseView()
                  : buildExpandView();
            }),
          ],
        ),
      ),
    );
  }

  Widget buildCollapseView() {
    return Column(
      children: state.sourceList.map((item) {
        return buildTypeTitleItem(item, onTap: () {});
      }).toList(),
    );
  }

  Widget buildExpandView() {
    return Obx(() {
      return Column(
        children: [
          ...state.sourceList.map((value) {
            switch (value.classifyType) {
              case 7:
                return RecommendCommunityCell(
                    value, () => logic.sourceLike(value)).onOpaqueTap(() {
                  if (value.classifyType == 4) {
                    Get.todayRecommend(value.dynamicId ?? 0);
                  } else if (value.classifyType == 9) {
                    Get.toVideoDetail(value.dynamicId ?? 0);
                  } else if (value.classifyType == 7) {
                    Get.toGameDetail(value.dynamicId ?? 0);
                  } else {
                    Get.toPostDetail(value.dynamicId ?? 0,
                        state.sourceList.map((e) => e.dynamicId ?? 0).toList());
                  }
                });
              case 9:
                return RecommendVideoCell(value, () => logic.sourceLike(value));
              default:
                return RecommendCommunityCell(
                    value, () => logic.sourceLike(value)).onOpaqueTap(() {
                  if (value.classifyType == 4) {
                    Get.todayRecommend(value.dynamicId ?? 0);
                  } else if (value.classifyType == 9) {
                    Get.toVideoDetail(value.dynamicId ?? 0);
                  } else if (value.classifyType == 7) {
                    Get.toGameDetail(value.dynamicId ?? 0);
                  } else {
                    Get.toPostDetail(value.dynamicId ?? 0,
                        state.sourceList.map((e) => e.dynamicId ?? 0).toList());
                  }
                });
            }
          }),
          buildAdItem(),
        ],
      );
    });
  }

  Widget buildPostHeader() {
    return Column(
      children: [
        SizedBox(
          height: 10.h,
        ),
        Card(
          margin: EdgeInsets.symmetric(horizontal: 12.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          color: AppColor.white,
          child: Column(
            children: [
              Obx(() {
                return ImageView(
                  src: isEmpty(state.detail.value.coverImg)
                      ? ""
                      : state.detail.value.coverImg!.first,
                  width: double.infinity,
                  height: 317.h,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.r),
                      topRight: Radius.circular(8.r)),
                );
              }),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 19.h),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Obx(() {
                    return Text(
                      state.detail.value.title ?? '',
                      style: TextStyle(
                          fontSize: 14.w,
                          color: AppColor.color_666666,
                          height: 1.5),
                    );
                  }),
                ),
              ),
              Obx(() {
                return Text(
                  "发布人：${state.detail.value.nickName ?? ''}",
                  style:
                      TextStyle(fontSize: 12.w, color: AppColor.color_919192),
                );
              }),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => logic.dynamicLike(),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() {
                      return Image.asset(
                        state.detail.value.like == true
                            ? AppImagePath.planet_ic_collected
                            : AppImagePath.planet_ic_collect,
                        width: 17.w,
                      );
                    }),
                    SizedBox(
                      width: 3.w,
                    ),
                    Obx(() {
                      return Text(
                        Utils.numFmt(state.detail.value.fakeLikes ?? 0),
                        style: TextStyle(
                            fontSize: 12.w, color: AppColor.color_b9b9b9),
                      );
                    }),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () => DialogUtils.showPostCommentDialog(state.dynamicId),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AppImagePath.planet_ic_post_comment,
                      width: 17.w,
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    Obx(() {
                      return Text(
                        "${state.detail.value.commentNum ?? 0}",
                        style: TextStyle(
                            fontSize: 12.w, color: AppColor.color_b9b9b9),
                      );
                    }),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppImagePath.planet_ic_post_forward,
                    width: 17.w,
                  ),
                  SizedBox(
                    width: 3.w,
                  ),
                  Text(
                    "分享",
                    style:
                        TextStyle(fontSize: 12.w, color: AppColor.color_b9b9b9),
                  ),
                ],
              ),
            ).onTap(() => Get.toShare()),
          ],
        ),
        SizedBox(
          height: 15.h,
        ),
        Container(
          color: AppColor.color_F7F7F7,
          height: 6.h,
          width: double.infinity,
        ),
      ],
    );
  }

  Widget buildAdItem() {
    return Column(
      children: [
        SizedBox(
          height: 15.h,
        ),
        AdBanner(
          adress: AdPlaceNameEnum.PLAY_PAGE,
          height: 106.h,
        ),
        SizedBox(
          height: 15.h,
        ),
        Container(
          color: AppColor.color_F7F7F7,
          height: 6.h,
          width: double.infinity,
        ),
      ],
    );
  }

  Widget buildTypeTitleItem(DynamicSourceModel item, {Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor.color_e5fffe,
                borderRadius: BorderRadius.circular(4.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 3.h),
              child: Text(
                item.classifyName(),
                style: TextStyle(fontSize: 14.w, color: AppColor.color_27d4d0),
              ),
            ),
            SizedBox(
              width: 6.w,
            ),
            Expanded(
              child: Text(
                item.title ?? '',
                style: TextStyle(
                    fontSize: 14.w,
                    color: AppColor.color_919192,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColor.color_919192),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
