import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/mine/anchor_center/message_group/voice_recording_screen.dart';
import 'package:permission_handler/permission_handler.dart';

///自定义toast
showToast(String message) {
  SmartDialog.showToast(
    message,
    alignment: Alignment.center,
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: AppColor.translucent_50,
          borderRadius: BorderRadius.circular(5.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Text(
          message,
          style: TextStyle(
            color: AppColor.white,
            fontSize: 16.w,
          ),
        ),
      );
    },
  );
}

dismiss({String? tag}) {
  SmartDialog.dismiss(tag: tag);
}

showAlertDialog(
  BuildContext context, {
  double? width,
  double? height,
  Widget? topSpace,
  Widget? titleWidget,
  String? title,
  Widget? titleSpace,
  TextStyle? titleTextStyle,
  Color? titleTextColor,
  String? message,
  TextStyle? messageTextStyle,
  Color? messageTextColor,
  TextAlign? messageTextAlign,
  Widget? content,
  Widget? contentSpace,
  String leftText = "取消",
  String rightText = "确定",
  TextStyle? leftTextStyle,
  TextStyle? rightTextStyle,
  Color? leftTextColor,
  Color? rightTextColor,
  VoidCallback? onLeftButton,
  VoidCallback? onRightButton,
  Color? leftBgColor,
  Color? rightBgColor,
  String? leftImage,
  Widget? leftWidget,
  String? rightImage,
  Widget? rightWidget,
  bool showRightImageBg = true,
  bool clickMaskDismiss = false,
  bool isSingleButton = false,
  bool onRightIsDismiss = true,
  VoidCallback? onMask,
  Decoration? decoration,
  Color? backgroundColor,
  String? backgroundImage,
  BoxFit? fit,
}) {
  SmartDialog.show(
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    builder: (context) {
      return Container(
        width: width ?? 300.w,
        height: height,
        decoration: decoration ??
            BoxDecoration(
              color: backgroundColor ?? AppColor.white,
              borderRadius: BorderRadius.circular(12.w),
              image: backgroundImage != null
                  ? DecorationImage(
                      image: AssetImage(backgroundImage),
                      fit: fit ?? BoxFit.cover,
                    )
                  : null,
            ),
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            topSpace ?? 20.verticalSpace,
            titleWidget ??
                Text(
                  title ?? "",
                  style: titleTextStyle ??
                      TextStyle(
                        color: titleTextColor ?? AppColor.color_202123,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w600,
                      ),
                ),
            titleSpace ?? 20.verticalSpace,
            content ??
                Text(
                  message ?? "",
                  style: messageTextStyle ??
                      TextStyle(
                        color: messageTextColor ?? AppColor.color_919192,
                        fontSize: 14.w,
                      ),
                  textAlign: messageTextAlign ?? TextAlign.start,
                ),
            contentSpace ?? 27.verticalSpace,
            Row(
              children: [
                Visibility(
                    visible: !isSingleButton,
                    child: Expanded(
                        flex: 1,
                        child: leftWidget ??
                            AppBgView(
                              width: double.infinity,
                              height: 40.w,
                              backgroundColor: leftBgColor ?? AppColor.white,
                              border: Border.all(
                                color: AppColor.color_27d4d0,
                              ),
                              imagePath: leftImage,
                              radius: 20.w,
                              text: leftText,
                              textSize: 14.w,
                              textColor: leftTextColor ?? AppColor.color_27d4d0,
                              textStyle: leftTextStyle,
                              onTap: () {
                                dismiss();
                                onLeftButton?.call();
                              },
                            ))),
                Visibility(
                  visible: !isSingleButton,
                  child: 16.horizontalSpace,
                ),
                Expanded(
                    flex: 1,
                    child: rightWidget ??
                        AppBgView(
                          width: double.infinity,
                          height: 40.w,
                          backgroundColor:
                              rightBgColor ?? AppColor.color_27d4d0,
                          imagePath: showRightImageBg
                              ? rightImage ?? AppImagePath.app_default_button_bg
                              : null,
                          radius: 20.w,
                          text: rightText,
                          textSize: 14.w,
                          textColor: rightTextColor ?? AppColor.white,
                          textStyle: rightTextStyle,
                          onTap: () {
                            if (onRightIsDismiss) {
                              dismiss();
                            }
                            onRightButton?.call();
                          },
                        )),
              ],
            ),
            20.verticalSpace,
          ],
        ),
      );
    },
  );
}

Future<void> showVoiceDialog({Function(String, int)? onConfirm}) async {
  // 检查麦克风权限
  PermissionStatus micStatus = await Permission.microphone.status;
  if (!micStatus.isGranted) {
    micStatus = await Permission.microphone.request();
    if (!micStatus.isGranted) {
      showAlertDialog(Get.context!,
          title: "权限被拒绝",
          message: "请在系统设置中开启麦克风权限，以使用录音功能。",
          rightText: "去设置", onRightButton: () {
        openAppSettings(); // 跳转到系统设置
        dismiss();
      });
      return;
    }
  }

  // 检查存储权限（仅 Android 需要）
  if (await Permission.storage.isDenied) {
    PermissionStatus storageStatus = await Permission.storage.request();
    if (!storageStatus.isGranted) {
      showAlertDialog(Get.context!,
          title: "权限被拒绝",
          message: "请在系统设置中开启文件存储权限，以使用存储功能。",
          rightText: "去设置", onRightButton: () {
        openAppSettings(); // 跳转到系统设置
        dismiss();
      });
      return;
    }
  }

  // 权限已授予，打开录音界面
  Get.bottomSheet(VoiceRecordingScreen(
    title: '录制语音',
    onConfirm: onConfirm,
  ));
}
showAlertDialogWithClose(
    BuildContext context, {
      double? width,
      required double height,
      Widget? topSpace,
      Widget? titleWidget,
      String? title,
      Widget? titleSpace,
      TextStyle? titleTextStyle,
      Color? titleTextColor,
      String? message,
      TextStyle? messageTextStyle,
      Color? messageTextColor,
      TextAlign? messageTextAlign,
      Widget? content,
      Widget? contentSpace,
      String leftText = "取消",
      String rightText = "确定",
      TextStyle? leftTextStyle,
      TextStyle? rightTextStyle,
      Color? leftTextColor,
      Color? rightTextColor,
      VoidCallback? onLeftButton,
      VoidCallback? onRightButton,
      Color? leftBgColor,
      Color? rightBgColor,
      String? leftImage,
      Widget? leftWidget,
      String? rightImage,
      Widget? rightWidget,
      bool showRightImageBg = true,
      bool clickMaskDismiss = false,
      bool isSingleButton = false,
      bool onRightIsDismiss = true,
      VoidCallback? onMask,
      Decoration? decoration,
      Color? backgroundColor,
      String? backgroundImage,
      BoxFit? fit,
      double? closeTopSpace,
    }) {
  SmartDialog.show(
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    builder: (context) {
      return Container(
        width: width ?? 300.w,
        height: height,
        decoration: decoration ??
            BoxDecoration(
              color: backgroundColor ?? AppColor.white,
              borderRadius: BorderRadius.circular(12.w),
              image: backgroundImage != null
                  ? DecorationImage(
                image: AssetImage(backgroundImage),
                fit: fit ?? BoxFit.cover,
              )
                  : null,
            ),
        child: Stack(
          children: [
            Positioned.fill(
                left: 30.w,
                right: 30.w,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    topSpace ?? 20.verticalSpace,
                    titleWidget ??
                        Text(
                          title ?? "",
                          style: titleTextStyle ??
                              TextStyle(
                                color: titleTextColor ?? AppColor.color_202123,
                                fontSize: 16.w,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                    titleSpace ?? 20.verticalSpace,
                    content ??
                        Text(
                          message ?? "",
                          style: messageTextStyle ??
                              TextStyle(
                                color:
                                messageTextColor ?? AppColor.color_919192,
                                fontSize: 14.w,
                              ),
                          textAlign: messageTextAlign ?? TextAlign.start,
                        ),
                    contentSpace ?? 27.verticalSpace,
                    Row(
                      children: [
                        Visibility(
                            visible: !isSingleButton,
                            child: Expanded(
                                flex: 1,
                                child: leftWidget ??
                                    AppBgView(
                                      width: double.infinity,
                                      height: 40.w,
                                      backgroundColor:
                                      leftBgColor ?? AppColor.white,
                                      border: Border.all(
                                        color: AppColor.color_27d4d0,
                                      ),
                                      imagePath: leftImage,
                                      radius: 20.w,
                                      text: leftText,
                                      textSize: 14.w,
                                      textColor: leftTextColor ??
                                          AppColor.color_27d4d0,
                                      textStyle: leftTextStyle,
                                      onTap: () {
                                        dismiss();
                                        onLeftButton?.call();
                                      },
                                    ))),
                        Visibility(
                          visible: !isSingleButton,
                          child: 16.horizontalSpace,
                        ),
                        Expanded(
                            flex: 1,
                            child: rightWidget ??
                                AppBgView(
                                  width: double.infinity,
                                  height: 40.w,
                                  backgroundColor:
                                  rightBgColor ?? AppColor.color_27d4d0,
                                  imagePath: showRightImageBg
                                      ? rightImage ??
                                      AppImagePath.app_default_button_bg
                                      : null,
                                  radius: 20.w,
                                  text: rightText,
                                  textSize: 14.w,
                                  textColor: rightTextColor ?? AppColor.white,
                                  textStyle: rightTextStyle,
                                  onTap: () {
                                    if (onRightIsDismiss) {
                                      dismiss();
                                    }
                                    onRightButton?.call();
                                  },
                                )),
                      ],
                    ),
                    20.verticalSpace,
                  ],
                )),
            Positioned(
                  top: closeTopSpace ?? 20,
                  right: 0,
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Image.asset(
                      AppImagePath.community_dialog_close,
                      width: 12.w,
                      height: 12.w,
                    ).onOpaqueTap(() {
                      dismiss();
                      Get.back();
                    }),
                  ),
                ),
          ],
        ),
      );
    },
  );
}