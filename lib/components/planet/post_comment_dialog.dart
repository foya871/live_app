import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/services/user_service.dart';
import '../../assets/app_color.dart';
import '../../http/api/api.dart';
import '../../model/comment/comment_dynamic_model.dart';
import '../../utils/dialog_utils.dart';
import '../../utils/utils.dart';
import '../../utils/widget_utils.dart';
import '../easy_toast.dart';
import '../image_view.dart';
import '../no_more/no_data.dart';

class PostCommentDialog extends StatefulWidget {
  int dynamicId;
  PostCommentDialog(this.dynamicId);

  @override
  State<StatefulWidget> createState() => StatePostCommentDialog();
}

class StatePostCommentDialog extends State<PostCommentDialog> {
  // var childList = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"];
  var refreshController = EasyRefreshController(
      controlFinishLoad: true, controlFinishRefresh: true);
  var comments = RxList<CommentDynamicModel>.empty(growable: true);
  var page = 1;

  late StreamSubscription<bool> keyboardSubscription;
  // var keyboardController = KeyboardVisibilityController();
  ///需要回复的评论
  Rx<CommentDynamicModel?> replyItem = Rx(null);

  ///输入框焦点
  var inputFocus = FocusNode();

  ///文本控制器
  var textEditingController = TextEditingController();

  @override
  void initState() {
    loadData(true);
    // Subscribe
    var keyboardVisibilityController = KeyboardVisibilityController();
    keyboardSubscription =
        keyboardVisibilityController.onChange.listen((visible) {
      if (!visible) {
        ///软键盘隐藏 清空回复对象
        replyItem.value = null;
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    keyboardSubscription.cancel();
    super.dispose();
  }

  void loadData(bool refresh) {
    if (refresh) {
      page = 1;
    }
    Api.getDynamicCommentList(page, 10, widget.dynamicId).then((result) {
      page++;
      if (refresh) {
        comments.assignAll(result ?? []);
        refreshController.finishRefresh();
      } else {
        comments.addAll(result ?? []);
        refreshController.finishLoad();
      }
    });
  }

  void loadChildData(CommentDynamicModel item) {
    Api.getDynamicCommentList(1, 100, widget.dynamicId,
            parentId: "${item.commentId ?? 0}")
        .then((result) {
      item.replys = result ?? [];
      item.expand = true;
      comments.refresh();
    });
  }

  ///发送评论
  void submitComment(String text) {
    if (isEmpty(text)) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    Api.communitySaveComment(widget.dynamicId, text,
            parentId: replyItem.value?.commentId)
        .then((result) {
      loadData(true);
      textEditingController.clear();
      inputFocus.unfocus();
      final UserService userService = Get.find();
      EasyToast.show(userService.isVipMax ? '评论成功' : '评论成功，请等待审核');
    });
  }

  ///评论点赞
  void commentPraise(CommentDynamicModel item) {
    Api.commentPraise(
            commentId: item.commentId ?? 0, isLike: item.isLike == true)
        .then((result) {
      item.isLike = !item.isLike!;
      comments.refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18.r), topRight: Radius.circular(18.r)),
      ),
      height: 0.75.sh,
      width: 1.sw,
      padding: EdgeInsets.only(bottom: GetPlatform.isIOS ? 20.h : 10.h),
      child: KeyboardDismissOnTap(
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColor.color_e2e2e2,
                borderRadius: BorderRadius.circular(2.r),
              ),
              height: 3.h,
              width: 148.w,
            ),
            SizedBox(
              height: 14.h,
            ),
            Text(
              "全部评论",
              style: TextStyle(
                  fontSize: 14.w,
                  color: AppColor.black,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 14.h,
            ),
            Divider(
              color: AppColor.color_F0F0F0,
              height: 1.h,
            ),
            Expanded(
                child: EasyRefresh(
              controller: refreshController,
              onRefresh: () => loadData(true),
              onLoad: () => loadData(false),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 15.h,
                    ),
                    Obx(() {
                      return Column(
                        children: [
                          if (isEmpty(comments)) const NoData(),
                          ...comments.map((item) => buildCommentItem(item)),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            )),
            Container(
              color: AppColor.color_f4f4f4,
              height: 58.h,
              width: 1.sw,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                height: 38.h,
                margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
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
                      child: Obx(() {
                        return WidgetUtils.buildTextField(
                            null,
                            38.h,
                            12.w,
                            AppColor.color_333333,
                            isEmpty(replyItem.value)
                                ? "绝世好帖，给你点赞"
                                : "回复 ${replyItem.value?.nickName ?? ''}",
                            hintColor: AppColor.color_b9b9b9,
                            inputType: TextInputType.text,
                            textEditingController: textEditingController,
                            focusNode: inputFocus,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (text) {
                          submitComment(text);
                        }, inputFormatters: [
                          LengthLimitingTextInputFormatter(200)
                        ]);
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
                    onTap: () => commentPraise(item),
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
                                replyItem.value = item;
                                replyItem.refresh();
                                inputFocus.requestFocus();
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
                          comments.refresh();
                        } else {
                          if (isEmpty(item.replys)) {
                            loadChildData(item);
                          } else {
                            item.expand = true;
                            comments.refresh();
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
