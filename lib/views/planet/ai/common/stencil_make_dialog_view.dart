import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/rich_text_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/components/upload/upload_image_video_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/logger.dart';
import 'package:live_app/views/planet/ai/common/ai_enum.dart';
import 'package:live_app/views/planet/ai/common/ai_tip_dialog_view.dart';
import 'package:live_app/views/planet/ai/common/ai_utils.dart';

import '../../../../components/upload/upload_enum.dart';
import '../../../../services/user_service.dart';

class StencilMakeDialogView extends StatefulWidget {
  final bool isVideo;
  final String stencilId;
  final String title;
  final String coverImageUrl;
  final double price;

  const StencilMakeDialogView({
    super.key,
    required this.isVideo,
    required this.stencilId,
    required this.title,
    required this.coverImageUrl,
    required this.price,
  });

  @override
  State<StencilMakeDialogView> createState() => _StencilMakeDialogViewState();
}

class _StencilMakeDialogViewState extends State<StencilMakeDialogView> {
  final userService = Get.find<UserService>();
  Uint8List? imageBytes;
  var aiNum = 0;

  @override
  void initState() {
    aiNum = widget.isVideo
        ? userService.user.aiVideoChangeFaceNum ?? 0
        : userService.user.aiImgChangeFaceNum ?? 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        15.verticalSpace,
        _buildStencilTitle(title: widget.title),
        10.verticalSpace,
        _buildStencilCoverImage(),
        10.verticalSpace,
        _buildStencilTitle(title: "上传脸部信息", isShowClose: false),
        6.verticalSpace,
        _buildUploadFaceInfo(),
        15.verticalSpace,
        _buildMakeButton(),
        30.verticalSpace,
      ],
    ).paddingSymmetric(horizontal: 15.w);
  }

  Widget _buildStencilTitle({required String title, bool isShowClose = true}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextView(
          text: title,
          color: AppColor.color_979797,
          fontSize: 15.w,
          maxLines: 1,
        ),
        const Spacer(),
        isShowClose
            ? Icon(
                Icons.close,
                color: AppColor.color_979797,
                size: 20.w,
              ).onOpaqueTap(() {
                Get.back();
              })
            : const SizedBox.shrink(),
      ],
    );
  }

  Widget _buildStencilCoverImage() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Center(
          child: ImageView(
            src: widget.coverImageUrl,
            width: widget.isVideo ? double.infinity : null,
            height: 180.w,
            borderRadius: Styles.borderRadius.all(5.w),
          ),
        ),
        widget.isVideo
            ? ImageView(
                src: AppImagePath.ai_palyer,
                width: 40.w,
                height: 40.w,
              )
            : const SizedBox.shrink()
      ],
    ).onOpaqueTap(() {
      if (widget.isVideo) {}
    });
  }

  Widget _buildUploadFaceInfo() {
    return UploadImageVideoView(
      width: double.infinity,
      height: 180.w,
      maxLength: 1,
      defaultAddImage: AppImagePath.ai_upload_example_add,
      type: UploadType.image,
      imageFormat: const ['png', 'jpg', 'jpeg'],
      isUploadImmediately: false,
      permission: showPermission,
      onCheckCallback: (type, images, videos) {
        if (images.isNotEmpty) {
          imageBytes = images.first;
        } else {
          imageBytes = null;
        }
      },
    );
  }

  bool get showPermission =>
      aiNum == 0 && (Get.find<UserService>().assets.gold ?? 0) < widget.price;

  Widget _buildMakeButton() {
    return SizedBox(
      height: 40.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          RichTextView(
            text: "金币价:${widget.price}免费次数:${aiNum}",
            specifyTexts: ["${widget.price}", "${aiNum}"],
            style: TextStyle(
              color: AppColor.color_979797,
              fontSize: 12.w,
            ),
            highlightStyle: TextStyle(
              color: AppColor.color_27d4d0,
              fontSize: 18.w,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          AppBgView(
            height: 40.w,
            radius: 20.w,
            text: "立即制作",
            imagePath: AppImagePath.app_default_button_bg,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            textColor: AppColor.white,
            textSize: 15.w,
            onTap: () {
              logger.d(showPermission);
              if (showPermission) {
                ///金币不足
                DialogUtils.showGoldNotEnoughDialog();
                return;
              }
              if (imageBytes != null && imageBytes!.isNotEmpty) {
                showAlertDialog(
                  context,
                  title: "请选择一张清晰人脸照",
                  content: const AiTipDialogView(),
                  leftText: "不同意",
                  rightText: "同意并上传",
                  onRightButton: () {
                    AiUtils.makeChangeFace(
                      aiType: widget.isVideo
                          ? AiType.changeFaceVideo
                          : AiType.changeFacePicture,
                      stencilId: widget.stencilId,
                      costGold: widget.price,
                      imageBytes: imageBytes!,
                    );
                  },
                );
              } else {
                showAlertDialog(
                  context,
                  title: "温馨提示",
                  message: "先上传人脸照片才可以使用",
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
