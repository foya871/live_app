import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/components/upload/upload_image_video_view.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:tuple/tuple.dart';

import '../../../../generate/app_image_path.dart';
import 'apply_anchor_page_controller.dart';

class ApplyAnchorPage extends GetView<ApplyAnchorPageController> {
  const ApplyAnchorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_FEFEFE,
      appBar: AppBar(title: const Text('申请成为1v1主播')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.verticalSpace,
                _buildUploadView(),
                20.verticalSpace,
                Container(height: 6.w, color: COLOR.color_f7f7f7),
                24.verticalSpace,

                ///主播类型
                _buildAnchorType(),

                ///性别
                _buildAnchorSex(),

                ///年龄
                _buildAgeView(),

                ///简介
                _buildIntroductionView(),
                40.verticalSpace,
              ],
            ),
          ),
        ),
        AppBgView(
          height: 40.w,
          radius: 20.w,
          imagePath: AppImagePath.app_default_button_bg,
          margin: EdgeInsets.symmetric(horizontal: 40.w),
          text: '提交',
          textSize: 14.w,
          textColor: COLOR.white,
          onTap: () => controller.submit(),
        ),
        20.verticalSpace,
      ],
    );
  }

  /// 上传群头像
  _buildUploadView() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          UploadImageVideoView(
            width: 118.w,
            height: 118.w,
            defaultAddImage: AppImagePath.mine_anchor_create_group_add,
            maxLength: 9,
            onSuccessCallback: (type, images, video) {
              if (images.isNotEmpty) {
                controller.imagePath = images;
              }
              if (video.isNotEmpty) {
                if (video.first.item1.isNotEmpty &&
                    video.first.item2.isNotEmpty) {
                  controller.video = Tuple2(video.first.item1, video.first.item2);
                }
              }
            },
          ),
          30.horizontalSpace,
          TextView(
              text: '上传至少一段正脸\n视频或图片', fontSize: 14.w, color: COLOR.color_919192),
        ],
      ).paddingHorizontal(15.w),
    );
  }

  /// 主播类型
  _buildAnchorType() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: TextView(
            text: '1v1主播类型',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ),
        ),
        25.horizontalSpace,
        Expanded(
            flex: 2,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        flex: 1,
                        child: Obx(() => _buildCheckBox(
                              '露脸',
                              selected: controller.isShowFace.value,
                              onTap: () => controller.isShowFace.value = true,
                            ))),
                    Expanded(
                        flex: 1,
                        child: Obx(() => _buildCheckBox(
                              '不露脸',
                              selected: !controller.isShowFace.value,
                              onTap: () => controller.isShowFace.value = false,
                            ))),
                  ],
                ),
                Container(
                  height: 1.w,
                  color: COLOR.color_F0F0F0,
                ),
              ],
            )),
      ],
    ).paddingHorizontal(15.w);
  }

  ///主播性别
  _buildAnchorSex() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: TextView(
            text: '性别',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ),
        ),
        25.horizontalSpace,
        Expanded(
            flex: 2,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        flex: 1, child: _buildCheckBox('女', selected: true)),
                    Expanded(
                      flex: 1,
                      child: TextView(
                        text: '主播性别仅限女',
                        fontSize: 12.w,
                        color: COLOR.color_919192,
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 1.w,
                  color: COLOR.color_F0F0F0,
                ),
              ],
            )),
      ],
    ).paddingHorizontal(15.w);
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
        TextView(text: text, fontSize: 14.w, color: COLOR.color_27d4d0),
      ],
    );
  }

  ///年龄
  _buildAgeView() {
    return Container(
      height: 60.w,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Expanded(
              flex: 1,
              child: TextView(
                  text: '年龄', fontSize: 14.w, color: COLOR.color_333333)),
          25.horizontalSpace,
          Expanded(
            flex: 2,
            child: TextField(
              controller: controller.ageController,
              style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
              decoration: InputDecoration(
                border: const UnderlineInputBorder(
                  borderSide: BorderSide(color: COLOR.color_F0F0F0),
                ),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: COLOR.color_F0F0F0),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: COLOR.color_F0F0F0),
                ),
                hintText: '请输入年龄',
                hintStyle: TextStyle(fontSize: 13.w, color: COLOR.color_999999),
              ),
              maxLines: 1,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                LengthLimitingTextInputFormatter(2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ///简介
  _buildIntroductionView() {
    return Container(
      height: 80.w,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              flex: 1,
              child: TextView(
                  text: '简介', fontSize: 14.w, color: COLOR.color_333333)),
          25.horizontalSpace,
          Expanded(
            flex: 2,
            child: AppBgView(
              height: 80.w,
              backgroundColor: COLOR.color_F5F5F5,
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(8.w),
              radius: 8.w,
              child: TextField(
                controller: controller.infoController,
                style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: '请输入简介',
                  hintStyle:
                      TextStyle(fontSize: 13.w, color: COLOR.color_999999),
                ),
                maxLines: 3,
                maxLength: 100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
