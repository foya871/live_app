import 'package:city_pickers/city_pickers.dart';
import 'package:downloadsfolder/downloadsfolder.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/provinces_city/provinces_city_dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/logger.dart';

import 'edit_userinfo_page_controller.dart';

///编辑资料
class EditUserinfoPage extends GetView<EditUserinfoPageController> {
  const EditUserinfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("个人资料")),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          40.verticalSpace,
          Obx(() => ImageView(
                src: controller.logo.value,
                height: 84.w,
                width: 84.w,
                borderRadius: BorderRadius.circular(42.w),
                defaultPlace: AppImagePath.app_default_avatar,
              ).onOpaqueTap(() => controller.uploadAvatar())),
          TextView(
            text: "修改头像 >",
            color: AppColor.color_27d4d0,
            fontSize: 14.w,
          ).onOpaqueTap(() => controller.uploadAvatar()),
          27.verticalSpace,
          _buildTitleInputView("用户名", controller.nicknameController),
          _buildGenderView(), //性别
          _buildTitleInputView("年龄", controller.ageController),
          _buildTitleInputView("职业", controller.jobController),
          _buildTagView(), //标签
          _buildCityView(), //城市
          15.verticalSpace,
          _buildSignatureView(), //简介
          50.verticalSpace,
          AppBgView(
            height: 40.w,
            radius: 20.w,
            imagePath: AppImagePath.app_default_button_bg,
            text: "保存",
            textColor: AppColor.white,
            textSize: 14.w,
            onTap: () => controller.updateUserInfo(),
          ),
          30.verticalSpace,
        ],
      ).marginHorizontal(15.w),
    );
  }

  _buildGenderView() {
    return SizedBox(
      height: 50.w,
      child: Row(
        children: [
          SizedBox(
            width: 50.w,
            child: TextView(
              text: "性别",
              fontSize: 14.w,
              color: AppColor.color_333333,
            ),
          ),
          25.horizontalSpace,
          Expanded(
              child: Column(
            children: [
              Expanded(
                child: Obx(() => Row(
                      children: [
                        _buildGenderItemView(
                            '男', 2, controller.gender.value == 2),
                        30.horizontalSpace,
                        _buildGenderItemView(
                            '女', 1, controller.gender.value == 1),
                        30.horizontalSpace,
                        _buildGenderItemView(
                            '保密', 0, controller.gender.value == 0),
                      ],
                    )),
              ),
              _buildDivider(),
            ],
          ))
        ],
      ),
    );
  }

  _buildGenderItemView(String title, int type, bool isSelect) {
    return Row(
      children: [
        Icon(
          isSelect ? Icons.radio_button_checked : Icons.radio_button_unchecked,
          size: 20.w,
          color: isSelect ? AppColor.color_27d4d0 : AppColor.color_999999,
        ),
        5.horizontalSpace,
        TextView(
          text: title,
          fontSize: 14.w,
          color: isSelect ? AppColor.color_27d4d0 : AppColor.color_999999,
        ),
      ],
    ).onOpaqueTap(() {
      controller.gender.value = type;
    });
  }

  _buildTagView() {
    return SizedBox(
      height: 50.w,
      child: Row(
        children: [
          SizedBox(
            width: 50.w,
            child: TextView(
              text: "标签",
              fontSize: 14.w,
              color: AppColor.color_333333,
            ),
          ),
          25.horizontalSpace,
          Expanded(
              child: Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: 28.w,
                        ),
                        child: Obx(() => ListView.separated(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.userTags.length,
                              itemBuilder: (context, index) {
                                return AppBgView(
                                  radius: 14.w,
                                  backgroundColor: AppColor.color_27d4d0,
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 15.w),
                                  text: controller.userTags[index],
                                  textColor: AppColor.white,
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  5.horizontalSpace,
                            )),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 20.w,
                      color: AppColor.color_D8D8D8,
                    ).onOpaqueTap(() async {
                      final result = await Get.toNamed(
                        Routes.userTag,
                        arguments: controller.userTags,
                      );
                      if (result != null) {
                        controller.userTags.value = result;
                      }
                    }),
                  ],
                ),
              ),
              _buildDivider(),
            ],
          ))
        ],
      ),
    );
  }

  _buildCityView() {
    return SizedBox(
      height: 50.w,
      child: Row(
        children: [
          SizedBox(
            width: 50.w,
            child: TextView(
              text: "城市",
              fontSize: 14.w,
              color: AppColor.color_333333,
            ),
          ),
          25.horizontalSpace,
          Expanded(
            child: Row(
              children: [
                Obx(() =>
                    TextView(text: controller.cityName.value, fontSize: 14.w)),
                const Spacer(),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 20.w,
                  color: AppColor.color_D8D8D8,
                ).onOpaqueTap(() async {
                  showBottomSheetCityPicker(
                      provincesCityData: controller.provincesCity,
                      confirm: (result) {
                        controller.cityCode.value = result.item3;
                        controller.cityName.value = result.item4;
                        Get.back();
                      });
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildSignatureView() {
    return SizedBox(
      child: Row(
        children: [
          SizedBox(
            width: 50.w,
            child: TextView(
              text: "简介",
              fontSize: 14.w,
              color: AppColor.color_333333,
            ),
          ),
          25.horizontalSpace,
          Expanded(
            child: AppBgView(
              backgroundColor: AppColor.color_F5F5F5,
              radius: 12.w,
              padding: EdgeInsets.all(12.w),
              child: TextField(
                maxLines: 2,
                maxLength: 100,
                decoration: InputDecoration(
                  hintText: "请输入简介",
                  hintStyle: TextStyle(
                    color: AppColor.color_999999,
                    fontSize: 14.w,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildTitleInputView(
    String title,
    TextEditingController controller, {
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return SizedBox(
      height: 50.w,
      child: Row(
        children: [
          SizedBox(
            width: 50.w,
            child: TextView(
              text: title,
              fontSize: 14.w,
              color: AppColor.color_333333,
            ),
          ),
          25.horizontalSpace,
          Expanded(
            child: TextField(
              controller: controller,
              style: TextStyle(
                color: AppColor.color_333333,
                fontSize: 16.w,
              ),
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              decoration: InputDecoration(
                hintText: "请输入$title",
                hintStyle: TextStyle(
                  color: AppColor.color_999999,
                  fontSize: 14.w,
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: AppColor.color_27d4d0),
                ),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: AppColor.color_F0F0F0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildDivider() {
    return Container(height: 1.w, color: AppColor.color_F0F0F0);
  }
}
