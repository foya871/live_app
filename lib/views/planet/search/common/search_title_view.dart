import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/extension.dart';

class SearchTitleView extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onTap;

  SearchTitleView({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  State<SearchTitleView> createState() => _SearchTitleViewState();
}

class _SearchTitleViewState extends State<SearchTitleView> {
  var searchContent = ''.obs;

  @override
  void initState() {
    widget.controller.addListener(() {
      searchContent.value = widget.controller.text;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppBgView(
            height: 32.w,
            radius: 16.w,
            backgroundColor: AppColor.color_f1f1f1,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    style: TextStyle(
                      fontSize: 12.w,
                      color: AppColor.color_181818,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: '搜索你想看的',
                      hintStyle: TextStyle(
                        fontSize: 12.w,
                        color: AppColor.color_B0B0B0,
                      ),
                      border: InputBorder.none,
                      isCollapsed: true,
                    ),
                  ),
                ),
                Obx(() => searchContent.value.isEmpty
                    ? const SizedBox.shrink()
                    : Image.asset(
                        AppImagePath.app_default_close,
                        width: 15.w,
                        height: 15.w,
                      ).onOpaqueTap(() {
                        widget.controller.clear();
                      })),
              ],
            ),
          ),
        ),
        10.horizontalSpace,
        AppBgView(
          height: 32.w,
          radius: 16.w,
          backgroundColor: AppColor.color_24d4d0,
          text: '搜索',
          textSize: 12.w,
          textColor: AppColor.white,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          onTap: () => widget.onTap(widget.controller.text.trim()),
        ),
      ],
    );
  }
}
