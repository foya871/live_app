import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/components/upload/upload_enum.dart';
import 'package:live_app/components/upload/upload_image_video_view.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:tuple/tuple.dart';

import '../../../../generate/app_image_path.dart';
import 'start_live_page_controller.dart';

class StartLivePage extends GetView<StartLivePageController> {
  const StartLivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_FEFEFE,
      appBar: AppBar(title: const Text('1v1开播设置')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.verticalSpace,
          _buildUploadView(),
          20.verticalSpace,
          Container(height: 6.w, color: COLOR.color_f7f7f7),
          24.verticalSpace,

          ///标题
          _buildTextFieldView(
            controller: controller.titleController,
            title: '标题',
            hintText: '请输入标题（0/16）',
            keyboardType: TextInputType.text,
            inputFormatters: [LengthLimitingTextInputFormatter(16)],
          ),

          ///主播类型
          Obx(() => _buildAnchorCheckBox(
                '1v1主播类型',
                const [Tuple2("露脸", 1), Tuple2("不露脸", 2)],
                controller.isShowFaceIndex.value,
                onTap: (index) {
                  controller.isShowFaceIndex.value = index;
                },
              )),

          ///情趣类型
          _buildInterestTypeView(),

          ///性别
          Obx(() => _buildAnchorCheckBox(
                '性别',
                const [Tuple2("女", 1)],
                controller.sex.value,
                onTap: (index) {
                  controller.sex.value = index;
                },
              )),

          ///年龄
          _buildTextFieldView(
            controller: controller.ageController,
            title: '年龄',
            hintText: '请输入年龄',
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              LengthLimitingTextInputFormatter(2),
            ],
          ),

          ///职业
          _buildTextFieldView(
            controller: controller.jobController,
            title: '职业',
            hintText: '请输入职业:大学生、护士等',
            keyboardType: TextInputType.text,
            isShowBorder: false,
          ),
          Container(height: 6.w, color: COLOR.color_f7f7f7),
          15.verticalSpace,

          ///收费类型
          Obx(() => _buildAnchorCheckBox(
                '收费类型',
                const [Tuple2("按分钟收费", 1)],
                controller.chargeType.value,
                onTap: (index) {
                  controller.chargeType.value = index;
                },
              )),

          ///收费金额
          _buildTextFieldView(
            controller: controller.priceController,
            title: '收费金额',
            hintText: '请输入金币数量',
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r"^\d+\.?\d{0,2}")),
            ],
            isShowBorder: false,
          ),
          Container(height: 6.w, color: COLOR.color_f7f7f7),
          15.verticalSpace,
          TextView(
                  text: "收费说明：\n\n"
                      "1，收费类型通常1.99-9.99元/分钟，可根据实际情况定价\n\n"
                      "2，粉丝折扣是指，针对已加入您粉丝团的用户进行打折，折扣支持5折-9.9折，折扣支持小数点后一位！\n\n"
                      "3，参与平台新用户首单是指，用户进入平台后连线的第一位主播才享有此优惠，不针对任何老用户\n\n",
                  fontSize: 14.w,
                  color: COLOR.color_919192)
              .paddingHorizontal(15),
          20.verticalSpace,
          AppBgView(
            height: 40.w,
            radius: 20.w,
            imagePath: AppImagePath.app_default_button_bg,
            margin: EdgeInsets.symmetric(horizontal: 40.w),
            text: '提交',
            textSize: 14.w,
            textColor: COLOR.white,
            onTap: () => controller.checkSetting(),
          ),
          30.verticalSpace,
        ],
      ),
    );
  }

  /// 上传封面
  _buildUploadView() {
    return Row(
      children: [
        UploadImageVideoView(
          width: 118.w,
          height: 118.w,
          defaultAddImage: AppImagePath.mine_anchor_create_group_add,
          maxLength: 1,
          type: UploadType.image,
          onSuccessCallback: (type, images, video) {
            controller.coverImg = images.first;
          },
        ),
        30.horizontalSpace,
        TextView(
            text: '开播封面\n上传一张清晰正脸图片',
            fontSize: 14.w,
            color: COLOR.color_919192),
      ],
    ).paddingHorizontal(15.w);
  }

  /// 主播类型和性别
  _buildAnchorCheckBox(
      String title, List<Tuple2<String, int>> list, int selectedIndex,
      {Function(int index)? onTap}) {
    return Container(
        height: 50.w,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: TextView(
                text: title,
                fontSize: 14.w,
                color: COLOR.color_333333,
              ),
            ),
            25.horizontalSpace,
            Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Expanded(
                        child: Row(
                      children: list
                          .map((e) => Expanded(
                              flex: 1,
                              child: _buildCheckBox(
                                e.item1,
                                selected: e.item2 == selectedIndex,
                                onTap: () {
                                  onTap?.call(e.item2);
                                },
                              )))
                          .toList(),
                    )),
                    Container(
                      height: 1.w,
                      color: COLOR.color_F0F0F0,
                    ),
                  ],
                )),
          ],
        ));
  }

  _buildCheckBox(String text, {bool selected = false, Function()? onTap}) {
    return Row(
      children: [
        IconButton(
            onPressed: onTap,
            icon: Icon(
              selected
                  ? Icons.radio_button_checked_outlined
                  : Icons.radio_button_off_outlined,
              color: selected ? COLOR.color_27d4d0 : COLOR.color_919192,
              size: 20.w,
            )),
        TextView(text: text, fontSize: 14.w, color: COLOR.color_27d4d0)
            .onTap(onTap),
      ],
    );
  }

  /// 输入框
  _buildTextFieldView({
    required TextEditingController controller,
    required String title,
    required String hintText,
    required TextInputType keyboardType,
    List<TextInputFormatter>? inputFormatters,
    bool isShowBorder = true,
  }) {
    InputBorder border = isShowBorder
        ? const UnderlineInputBorder(
            borderSide: BorderSide(color: COLOR.color_F0F0F0, width: 1.0),
          )
        : InputBorder.none;
    return Container(
      height: 50.w,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Expanded(
              flex: 1,
              child: TextView(
                  text: title, fontSize: 14.w, color: COLOR.color_333333)),
          25.horizontalSpace,
          Expanded(
            flex: 2,
            child: TextField(
              controller: controller,
              style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
              decoration: InputDecoration(
                border: border,
                enabledBorder: border,
                focusedBorder: border,
                hintText: hintText,
                hintStyle: TextStyle(fontSize: 13.w, color: COLOR.color_999999),
              ),
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
            ),
          ),
        ],
      ),
    );
  }

  ///情趣类型
  _buildInterestTypeView() {
    return SizedBox(
      height: 50.w,
      child: Row(
        children: [
          /// 左侧标题
          Expanded(
            flex: 1,
            child: TextView(
              text: '情趣类型',
              fontSize: 14.w,
              color: COLOR.color_333333,
            ),
          ),
          25.horizontalSpace,

          /// 右侧兴趣列表 + 箭头按钮
          Expanded(
            flex: 2,
            child: Column(
              children: [
                SizedBox(
                  height: 48.w,
                  child: Row(
                    children: [
                      Expanded(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: 28.w,
                          ),
                          child: Obx(() => ListView.separated(
                                scrollDirection: Axis.horizontal,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                itemCount: controller.interestChecked.length,
                                itemBuilder: (context, index) {
                                  final item =
                                      controller.interestChecked[index];
                                  return AppBgView(
                                    height: 28.w,
                                    radius: 14.w,
                                    backgroundColor: AppColor.color_27d4d0,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.w),
                                    text: item,
                                    textColor: AppColor.white,
                                    textSize: 12.w,
                                  );
                                },
                                separatorBuilder:
                                    (BuildContext context, int index) =>
                                        10.horizontalSpace,
                              )),
                        ),
                      ),

                      /// 右侧箭头按钮
                      IconButton(
                        onPressed: () {
                          showInterestDialog();
                        },
                        icon: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: COLOR.color_999999,
                          size: 18.w,
                        ),
                      ),
                    ],
                  ),
                ),

                /// 底部线条
                Container(
                  height: 1.w,
                  color: COLOR.color_F0F0F0,
                ),
              ],
            ),
          ),
        ],
      ).paddingHorizontal(15.w),
    );
  }

  showInterestDialog() {
    Get.bottomSheet(
      AppBgView(
        backgroundColor: COLOR.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(18.w),
          topRight: Radius.circular(18.w),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.verticalSpace,
            Center(
              child: Obx(() => TextView(
                    text: '情趣类型(${controller.interestChecked.length}/3)',
                    fontSize: 16.w,
                    color: COLOR.color_282828,
                    fontWeight: FontWeight.w600,
                  )),
            ),
            20.verticalSpace,
            TextView(
              text: '情趣类型（可多选）',
              fontSize: 14.w,
              color: COLOR.color_282828,
            ).paddingHorizontal(15.w),
            20.verticalSpace,
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 15.w,
                  runSpacing: 15.w,
                  children: controller.interestList
                      .map((e) => Obx(() => AppBgView(
                            width: 70.w,
                            height: 30.w,
                            radius: 15.w,
                            backgroundColor: controller.interestChecked
                                    .contains(e.interestTitle ?? '')
                                ? AppColor.color_27d4d0
                                : AppColor.color_ededed,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            text: e.interestTitle ?? "",
                            textColor: controller.interestChecked
                                    .contains(e.interestTitle ?? "")
                                ? AppColor.white
                                : AppColor.color_525252,
                            textSize: 12.w,
                            onTap: () {
                              if (controller.interestChecked
                                  .contains(e.interestTitle ?? "")) {
                                controller.interestChecked
                                    .remove(e.interestTitle ?? "");
                              } else {
                                if (controller.interestChecked.length < 3) {
                                  controller.interestChecked
                                      .add(e.interestTitle ?? "");
                                }
                              }
                            },
                          )))
                      .toList(),
                ).paddingHorizontal(15.w),
              ),
            ),
            20.verticalSpace,
            AppBgView(
              height: 40.w,
              radius: 20.w,
              imagePath: AppImagePath.app_default_button_bg,
              margin: EdgeInsets.symmetric(horizontal: 40.w),
              text: '确定',
              textSize: 14.w,
              textColor: COLOR.white,
              onTap: () {
                Get.back();
              },
            ),
            30.verticalSpace,
          ],
        ),
      ),
    );
  }
}
