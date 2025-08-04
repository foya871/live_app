import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';

class WidgetUtils {
  static Widget buildButton(String text,
      {double? width,
      double? height,
      BoxDecoration? decoration,
      Widget? child,
      double? fontSize,
      FontWeight? fontWeight,
      Color? textColor,
      Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: decoration,
        width: width,
        height: height,
        alignment: Alignment.center,
        child: child ??
            Text(
              text,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: fontWeight,
                color: textColor,
              ),
            ),
      ),
    );
  }

  static AppBar buildAppBar(String title,
      {Color? backgroundColor, bool white = true, List<Widget>? actions}) {
    return AppBar(
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: white == true ? AppColor.color_7e7e7e : AppColor.white,
          size: 18.w,
        ),
      ),
      leadingWidth: 50.w,
      toolbarHeight: 45.h,
      title: Text(
        title,
        style: TextStyle(
            fontSize: 16.w,
            color: white == true ? AppColor.color_282d35 : AppColor.white),
      ),
      centerTitle: true,
      backgroundColor: backgroundColor,
      actions: actions,
    );
  }

  static AppBar buildRxAppBar(RxString title,
      {Color? backgroundColor, bool white = true, List<Widget>? actions}) {
    return AppBar(
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: white == true ? AppColor.color_7e7e7e : AppColor.white,
          size: 18.w,
        ),
      ),
      leadingWidth: 50.w,
      toolbarHeight: 45.h,
      title: Obx(() {
        return Text(
          title.value,
          style: TextStyle(
              fontSize: 16.w,
              color: white == true ? AppColor.color_282d35 : AppColor.white),
        );
      }),
      centerTitle: true,
      backgroundColor: backgroundColor,
      actions: actions,
    );
  }

  ///构建文本框
  static Widget buildTextField(double? width, double? height, double textSize,
      Color textColor, String? hint,
      {Color hintColor = AppColor.color_919192,
      String? defText,
      ValueChanged<String>? onChanged,
      TextInputType? inputType,
      bool obscureText = false,
      bool autofocus = false,
      bool enabled = true,
      int maxLines = 1,
      int? maxLength,
      EdgeInsetsGeometry? padding,
      List<TextInputFormatter>? inputFormatters,
      InputBorder? focusedBorder,
      BoxDecoration? decoration,
      TextEditingController? textEditingController,
      TextInputAction? textInputAction,
      ValueChanged<String>? onSubmitted,
      FocusNode? focusNode}) {
    padding ??= EdgeInsets.symmetric(horizontal: 10.w);

    return Container(
      decoration: decoration,
      padding: padding,
      width: width,
      height: height,
      alignment: Alignment.center,
      child: TextField(
        autofocus: autofocus,
        enabled: enabled,
        // cursorHeight: textSize,
        cursorColor: AppColor.color_27d4d0,
        maxLines: maxLines,
        maxLength: maxLength,
        focusNode: focusNode,
        controller: textEditingController ??
            TextEditingController.fromValue(TextEditingValue(
                text: defText ?? '',
                selection: TextSelection.fromPosition(TextPosition(
                    affinity: TextAffinity.downstream,
                    offset: defText?.length ?? 0)))),
        onChanged: onChanged,
        keyboardType: inputType,
        inputFormatters: inputFormatters,
        obscureText: obscureText,
        textInputAction: textInputAction,
        onSubmitted: onSubmitted,
        style: TextStyle(
            fontSize: textSize, color: textColor, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          enabled: enabled,
          isCollapsed: true,
          errorBorder: InputBorder.none,
          focusedBorder: focusedBorder,
          focusedErrorBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          hintStyle: TextStyle(fontSize: textSize, color: hintColor),
          labelStyle: TextStyle(fontSize: textSize, color: hintColor),
          errorStyle: TextStyle(fontSize: textSize, color: hintColor),
        ),
      ),
    );
  }
}
