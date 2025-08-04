import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/extension.dart';

import 'anchor_center_page_controller.dart';

class AnchorCenterPage extends GetView<AnchorCenterPageController> {
  const AnchorCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('主播中心')),
      backgroundColor: AppColor.color_FEFEFE,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 245.w,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Obx(() => ImageView(
                      src: controller.coverImg.value,
                      width: double.infinity,
                      height: 245.w,
                    )),
                Obx(() => controller.userService.user.userType != 3
                    ? AppBgView(
                        height: 38.w,
                        radius: 19.w,
                        backgroundColor: AppColor.white,
                        margin: EdgeInsets.symmetric(
                            horizontal: 60.w, vertical: 15.w),
                        text: '立即加入',
                        textColor: AppColor.black,
                        textSize: 14.w,
                        onTap: () => controller.onclick('立即加入'),
                      )
                    : const SizedBox.shrink())
              ],
            ),
          ),
          25.verticalSpace,
          Column(
            children: [
              Obx(() => GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 2.0,
                      crossAxisSpacing: 10.w,
                      mainAxisSpacing: 10.w,
                    ),
                    itemCount: controller.list.length,
                    itemBuilder: (context, index) {
                      return _buildItemView(controller.list[index]);
                    },
                  )),
              20.verticalSpace,
              Obx(() => AppBgView(
                    height: 38.w,
                    radius: 8.w,
                    imagePath: AppImagePath.mine_anchor_button_bg,
                    text: controller.onlineStats.value == 1 ? '直接上线' : '在线中',
                    textColor: AppColor.white,
                    textSize: 14.w,
                    onTap: () => controller.toggleOnline(),
                  )),
              8.verticalSpace,
              TextView(
                text: '修改上线信息',
                fontSize: 14.w,
                color: AppColor.color_919192,
              ).onOpaqueTap(() => controller.onclick('1v1开播设置')),
              30.verticalSpace,
            ],
          ).paddingHorizontal(12.w),
        ],
      ),
    );
  }

  _buildItemView(item) {
    return AppBgView(
      radius: 8.w,
      imagePath: item.item1,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
      onTap: () => controller.onclick(item.item2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextView(
            text: item.item2,
            fontSize: 14.w,
            color: AppColor.color_7651A2,
            fontWeight: FontWeight.w600,
          ),
          5.verticalSpace,
          TextView(
            text: item.item3,
            fontSize: 12.w,
            color: AppColor.color_666666,
          ),
        ],
      ),
    );
  }
}
