import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/components/upload/upload_enum.dart';
import 'package:live_app/components/upload/upload_image_video_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:tuple/tuple.dart';

import 'create_fan_group_page_controller.dart';

class CreateFanGroupPage extends GetView<CreateFanGroupPageController> {
  const CreateFanGroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_FEFEFE,
      appBar: AppBar(
          title: Obx(
              () => Text(controller.hasFansGroup.value ? '编辑粉丝团' : '创建粉丝团'))),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.verticalSpaceFromWidth,
          _buildUploadView(),
          20.verticalSpaceFromWidth,
          Container(height: 6.w, color: COLOR.color_f7f7f7),
          _buildGroupNameView(),
          Container(height: 6.w, color: COLOR.color_f7f7f7),
          20.verticalSpaceFromWidth,
          TextView(
            text: '加入粉丝团金币数量',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ).paddingHorizontal(15.w),
          20.verticalSpaceFromWidth,
          _buildCardView(
            controller: controller.monthlyPriceController,
            title: "月卡",
            hint: "请输入金额(19-99)",
            maxLength: 2,
          ),
          12.verticalSpaceFromWidth,
          _buildCardView(
            controller: controller.seasonPriceController,
            title: "季卡",
            hint: "请输入金额(29-199)",
            maxLength: 3,
          ),
          12.verticalSpaceFromWidth,
          _buildCardView(
            controller: controller.annualPriceController,
            title: "年卡",
            hint: "请输入金额(29-299)",
            maxLength: 3,
          ),
          // const Spacer(),
          40.verticalSpaceFromWidth,
          Obx(() => AppBgView(
                height: 40.w,
                radius: 20.w,
                imagePath: AppImagePath.app_default_button_bg,
                margin: EdgeInsets.symmetric(horizontal: 40.w),
                text: controller.hasFansGroup.value ? '修改' : '创建',
                textSize: 14.w,
                textColor: COLOR.white,
                onTap: () => controller.createFanGroup(),
              )),
          40.verticalSpaceFromWidth,
        ],
      ),
    );
  }

  /// 上传群头像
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
            controller.groupCover = images.first;
          },
        ),
        30.horizontalSpace,
        TextView(text: '上传群头像', fontSize: 14.w, color: COLOR.color_919192),
      ],
    ).paddingHorizontal(15.w);
  }

  ///设置群名称
  _buildGroupNameView() {
    return Container(
      height: 60.w,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          TextView(text: '设置群名称', fontSize: 14.w, color: COLOR.color_333333),
          60.horizontalSpace,
          Expanded(
            child: TextField(
              controller: controller.groupNameController,
              keyboardType: TextInputType.text,
              style: TextStyle(fontSize: 14.w, color: COLOR.black),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '请输入群名称(0/20)',
                hintStyle: TextStyle(fontSize: 14.w, color: COLOR.color_999999),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildCardView(
      {required TextEditingController controller,
      required String title,
      required String hint,
      required int maxLength}) {
    return AppBgView(
      height: 40.w,
      radius: 8.w,
      backgroundColor: COLOR.color_eafafb,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          TextView(text: title, fontSize: 14.w, color: COLOR.color_27d4d0),
          70.horizontalSpace,
          Expanded(
            child: TextField(
              controller: controller,
              style: TextStyle(fontSize: 12.w, color: COLOR.color_27d4d0),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: TextStyle(fontSize: 12.w, color: COLOR.color_27d4d0),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                LengthLimitingTextInputFormatter(maxLength),
              ],
              keyboardType: TextInputType.number,
            ),
          ),
        ],
      ),
    );
  }
}
