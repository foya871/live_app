import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/ad_banner/ad_view_list_horizontal.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/planet/video_detail/video_detail_logic.dart';
import 'package:live_app/views/planet/video_detail/video_detail_state.dart';

import '../../../assets/app_color.dart';
import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/comment/comment_dynamic_model.dart';
import '../../../utils/dialog_utils.dart';
import '../../../utils/enum.dart';
import '../../../utils/utils.dart';
import '../../../utils/widget_utils.dart';

class VideoCommentView extends StatelessWidget {
  final VideoDetailLogic logic = Get.put(VideoDetailLogic());
  final VideoDetailState state = Get.find<VideoDetailLogic>().state;

  @override
  Widget build(BuildContext context) {
    return KeyboardDismissOnTap(
      child: Column(
        children: [
          Expanded(
            child: EasyRefresh(
              controller: state.refreshController,
              onRefresh: () => logic.loadCommentData(true),
              onLoad: () => logic.loadCommentData(false),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding:
                          EdgeInsets.only(left: 12.w, right: 12.w, top: 10.h),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "评论列表",
                        style: TextStyle(
                            fontSize: 16.w,
                            color: AppColor.color_282828,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    12.verticalSpace,
                    const AdViewListHorizontal(
                            address: AdPlaceNameEnum.PLAY_MARK)
                        .paddingHorizontal(12.w),
                    SizedBox(
                      height: 20.h,
                    ),
                    Obx(() {
                      return Column(
                        children: state.comments.map((item) {
                          return buildCommentItem(item);
                        }).toList(),
                      );
                    }),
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
                SizedBox(
                  width: 12.w,
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      DialogUtils.showPostCommentDialog(state.videoId);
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
                                isEmpty(state.replyItem.value)
                                    ? "绝世好帖，给你点赞"
                                    : "回复 ${state.replyItem.value?.nickName ?? ''}",
                                hintColor: AppColor.color_b9b9b9,
                                inputType: TextInputType.text,
                                textEditingController:
                                    state.textEditingController,
                                focusNode: state.inputFocus,
                                textInputAction: TextInputAction.send,
                                onSubmitted: (text) {
                              logic.submitComment(text);
                            }, inputFormatters: [
                              LengthLimitingTextInputFormatter(200)
                            ]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => logic.dynamicLike(),
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Obx(() {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            logic.video.value.like == true
                                ? AppImagePath.planet_ic_collected
                                : AppImagePath.planet_ic_collect,
                            width: 15.w,
                          ),
                          Text(
                            Utils.numFmt(logic.video.value.fakeLikes ?? 0),
                            style: TextStyle(
                                fontSize: 12.w, color: AppColor.color_b9b9b9),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
                GestureDetector(
                  onTap: () => DialogUtils.showPostCommentDialog(state.videoId),
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppImagePath.planet_ic_post_comment,
                          width: 15.w,
                        ),
                        Obx(() {
                          return Text(
                            "${logic.video.value.commentNum ?? 0}",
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
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        AppImagePath.planet_ic_post_forward,
                        width: 15.w,
                      ),
                      Text(
                        "分享",
                        style: TextStyle(
                            fontSize: 12.w, color: AppColor.color_b9b9b9),
                      ),
                    ],
                  ),
                ).onTap(() => Get.toShare()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCommentItem(CommentDynamicModel item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 12.w,
        ),
        ImageView(
          src: item.logo ?? "",
          width: 40.w,
          height: 40.w,
          borderRadius: BorderRadius.circular(20.r),
        ),
        SizedBox(
          width: 6.w,
        ),
        Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              item.nickName ?? '',
                              style: TextStyle(
                                  fontSize: 12.w, color: AppColor.color_1a1a1a),
                            ),
                            SizedBox(
                              width: 6.w,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColor.color_F22F40,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4.w, vertical: 2.h),
                              child: Row(
                                children: [
                                  Image.asset(
                                    AppImagePath.planet_ic_authed,
                                    width: 14.w,
                                  ),
                                  Text(
                                    "已认证",
                                    style: TextStyle(
                                        fontSize: 10.w, color: AppColor.white),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        Text(
                          Utils.dateAgo(item.createdAt ?? ""),
                          style: TextStyle(
                              fontSize: 12.w, color: AppColor.color_919192),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => logic.commentPraise(item),
                    child: Column(
                      children: [
                        Image.asset(
                          item.isLike == true
                              ? AppImagePath.planet_ic_liked
                              : AppImagePath.planet_ic_like,
                          width: 15.w,
                        ),
                        SizedBox(
                          height: 7.h,
                        ),
                        Text(
                          "${item.fakeLikes ?? 0}",
                          style: TextStyle(
                              fontSize: 12.w, color: AppColor.color_919192),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 12.w,
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 6.h, right: 12.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text.rich(
                    TextSpan(
                        style: TextStyle(
                            fontSize: 14.w,
                            color: AppColor.color_333333,
                            height: 1.5),
                        children: [
                          TextSpan(text: item.content ?? ''),
                          WidgetSpan(
                              child: SizedBox(
                            width: 10.w,
                          )),
                          WidgetSpan(
                            child: GestureDetector(
                              onTap: () {
                                state.replyItem.value = item;
                                state.replyItem.refresh();
                                state.inputFocus.requestFocus();
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5.w,
                                ),
                                child: Text(
                                  "回复",
                                  style: TextStyle(
                                      fontSize: 12.w,
                                      color: AppColor.color_919192),
                                ),
                              ),
                            ),
                          ),
                        ]),
                  ),
                ),
              ),
              if ((item.replyNum ?? 0) > 0)
                Column(
                  children: [
                    if (item.expand == true)
                      ...item.replys
                              ?.map((value) => buildChildCommentItem(value)) ??
                          [],
                    SizedBox(
                      height: 5.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        if (item.expand == true) {
                          item.expand = false;
                          state.comments.refresh();
                        } else {
                          if (isEmpty(item.replys)) {
                            logic.loadChildData(item);
                          } else {
                            item.expand = true;
                            state.comments.refresh();
                          }
                        }
                      },
                      child: Row(
                        children: [
                          Text(
                            "——",
                            style: TextStyle(
                                fontSize: 15.sp, color: AppColor.color_919192),
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          Text(
                            item.expand == true ? "收起" : "展开全部评论",
                            style: TextStyle(
                                fontSize: 15.sp, color: AppColor.color_27d4d0),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildChildCommentItem(CommentDynamicModel item) {
    return Container(
      padding: EdgeInsets.only(top: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageView(
            src: item.logo ?? '',
            width: 24.w,
            height: 24.w,
            borderRadius: BorderRadius.circular(12.r),
          ),
          SizedBox(
            width: 6.w,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.nickName ?? '',
                      style: TextStyle(
                          fontSize: 12.w, color: AppColor.color_1a1a1a),
                    ),
                    SizedBox(
                      width: 6.w,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColor.color_F22F40,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                      child: Row(
                        children: [
                          Image.asset(
                            AppImagePath.planet_ic_authed,
                            width: 12.w,
                          ),
                          Text(
                            "已认证",
                            style: TextStyle(
                                fontSize: 8.sp, color: AppColor.white),
                          )
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 6.h,
                ),
                Text(
                  item.content ?? '',
                  style:
                      TextStyle(fontSize: 12.w, color: AppColor.color_333333),
                ),
                SizedBox(
                  height: 4.h,
                ),
                Text.rich(TextSpan(children: [
                  TextSpan(
                    text: Utils.dateAgo(item.createdAt ?? ''),
                    style:
                        TextStyle(fontSize: 12.w, color: AppColor.color_919192),
                  ),
                  WidgetSpan(
                      child: SizedBox(
                    width: 10.w,
                  )),
                  WidgetSpan(
                    child: GestureDetector(
                      child: Text(
                        "回复",
                        style: TextStyle(
                            fontSize: 11.w,
                            color: AppColor.color_919192,
                            height: 1.5),
                      ),
                    ),
                  ),
                ])),
              ],
            ),
          ),
          SizedBox(
            width: 3.w,
          ),
          GestureDetector(
            child: GestureDetector(
              child: Column(
                children: [
                  Image.asset(
                    item.isLike == true
                        ? AppImagePath.planet_ic_liked
                        : AppImagePath.planet_ic_like,
                    width: 15.w,
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  Text(
                    "${item.fakeLikes ?? 0}",
                    style:
                        TextStyle(fontSize: 12.w, color: AppColor.color_919192),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: 12.w,
          ),
        ],
      ),
    );
  }
}
