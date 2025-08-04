import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/upload/upload_enum.dart';
import 'package:live_app/components/upload/upload_image_video_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/extension.dart';

import '../../../../../assets/app_color.dart';
import '../../../../../components/ad_banner/ad_card_banner.dart';
import '../../../../../components/app_bg_view.dart';
import '../../../../../components/image_view.dart';
import '../../../../../components/rich_text_view.dart';
import '../../../../../components/text_view.dart';
import '../../../../../utils/enum.dart';
import 'pictures_removal_clothes_page_controller.dart';

class PicturesRemovalClothesPage
    extends GetView<PicturesRemovalClothesPageController> {
  const PicturesRemovalClothesPage({super.key});

  UserService get userService => Get.find<UserService>();

  bool get showPermission =>
      (userService.user.aiImgMoveClothesNum ?? 0) == 0 &&
      (Get.find<UserService>().assets.gold ?? 0) < controller.price;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          14.verticalSpace,
          const AdCardBanner(address: AdPlaceNameEnum.INDEXBANNER),
          12.verticalSpace,

          ///剩余次数
          Obx(() => AppBgView(
                height: 22.w,
                backgroundColor: AppColor.color_E9FEFE,
                text:
                    "当前剩余图片去衣次数:${controller.userService.user.aiImgMoveClothesNum ?? 0}",
                textColor: AppColor.color_27d4d0,
                textSize: 12.w,
              )),
          12.verticalSpace,

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UploadImageVideoView(
                width: double.infinity,
                height: 179.w,
                radius: 12.w,
                defaultAddImage: AppImagePath.ai_upload_add_bg,
                type: UploadType.image,
                maxLength: 1,
                imageFormat: const ["jpg", "png", "jpeg"],
                isUploadImmediately: false,
                permission: showPermission,
                onCheckCallback: (type, images, video) {
                  if (images.isNotEmpty) {
                    controller.imageBytes = images.first;
                    controller.progress.value = 0.5;
                  } else {
                    controller.imageBytes = null;
                    controller.progress.value = 0.12;
                  }
                },
              ),
              10.verticalSpace,
              RichTextView(
                text: "图片不可超过2M，上传间隔时间为60秒",
                style: TextStyle(color: AppColor.color_979797, fontSize: 12.w),
                specifyTexts: const ["2M", "60"],
                highlightStyle: const TextStyle(color: AppColor.color_27d4d0),
              ),
              SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 5.w,
                    activeTrackColor: AppColor.color_27d4d0,
                    inactiveTrackColor: AppColor.color_EEEEEE,
                    thumbColor: AppColor.color_27d4d0,
                    overlayColor: Colors.cyan.withOpacity(0.2),
                  ),
                  child: Obx(() => Slider(
                        value: controller.progress.value,
                        min: 0.0,
                        max: 1,
                        onChanged: (value) {},
                      ))),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Obx(() => _buildTipTextView(
                        '选择照片', controller.progress.value >= 0.12)),
                  ),
                  Expanded(
                    flex: 1,
                    child: Obx(() => _buildTipTextView(
                        '确认并上传', controller.progress.value >= 0.5)),
                  ),
                  Expanded(
                    flex: 1,
                    child: Obx(() => _buildTipTextView(
                        '一键去衣', controller.progress.value >= 0.9)),
                  ),
                ],
              ),
              20.verticalSpace,
              AppBgView(
                height: 42.w,
                radius: 21.w,
                imagePath: AppImagePath.app_default_button_bg,
                text: "上传",
                textColor: AppColor.white,
                textSize: 15.w,
                onTap: () {
                  if (showPermission) {
                    DialogUtils.showGoldNotEnoughDialog();
                    return;
                  }
                  controller.uploadMake();
                },
              ),
              20.verticalSpace,
              _buildTips(),
            ],
          ).paddingHorizontal(12.w),
        ],
      ),
    );
  }

  _buildTipTextView(String title, bool isProgress) {
    return TextView(
      text: title,
      color: isProgress ? AppColor.color_27d4d0 : AppColor.color_979797,
      fontSize: 12.w,
      textAlign: TextAlign.center,
    );
  }

  ///注意事项及示例
  _buildTips() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: "注意事项：",
          color: AppColor.color_333333,
          fontSize: 14.w,
          textHeight: 2.0,
        ),
        TextView(
          text: "1.照片只含一名人物\n"
              "2.图片不能过暗\n"
              "3.图片尽量清晰，否则会出现失败或影响效果",
          color: AppColor.color_979797,
          fontSize: 12.w,
          textHeight: 2.0,
        ),
        10.verticalSpace,
        TextView(
          text: "示例",
          color: AppColor.color_333333,
          fontSize: 14.w,
          textHeight: 2.0,
        ),
        10.verticalSpace,
        Row(
          children: [
            Expanded(
              flex: 1,
              child: ImageView(
                src: AppImagePath.ai_example_n,
                height: 224.w,
                fit: BoxFit.fill,
              ),
            ),
            10.horizontalSpace,
            Expanded(
              flex: 1,
              child: ImageView(
                src: AppImagePath.ai_example_y,
                height: 224.w,
                fit: BoxFit.fill,
              ),
            ),
          ],
        ),
        30.verticalSpace,
      ],
    ).paddingHorizontal(12.w);
  }
}
