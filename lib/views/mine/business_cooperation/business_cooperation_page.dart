/*
 * @Author: wangdazhuang
 * @Date: 2025-03-03 13:53:46
 * @LastEditTime: 2025-03-04 17:18:38
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /xhs_app/lib/views/mine/mine_group/my_micro_stamp_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/mine/official_group_model.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';

import '../../../components/app_bar/app_bar_view.dart';
import '../../../components/image_view.dart';
import 'business_cooperation_page_controller.dart';

class BusinessCooperationPage extends GetView<BusinessCooperationController> {
  const BusinessCooperationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_FEFEFE,
      appBar: AppBarView(title: const Text("商务合作")),
      body: Obx(
        () => controller.officialGroup.isNotEmpty
            ? ListView.separated(
                padding: EdgeInsets.all(12.w),
                itemCount: controller.officialGroup.length,
                itemBuilder: (context, index) {
                  OfficialGroupModel item = controller.officialGroup[index];
                  return _buildItemView(item);
                },
                separatorBuilder: (context, index) => 12.verticalSpace,
              )
            : const NoData(),
      ),
    );
  }

  _buildItemView(OfficialGroupModel item) {
    return AppBgView(
      height: 70.w,
      radius: 8.w,
      backgroundColor: AppColor.color_eafafb,
      padding: EdgeInsets.only(left: 10.w, right: 20.w),
      onTap: () {
        if (item.link != null) {
          jumpExternalAddress(item.link ?? "", null);
        }
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            src: AppImagePath.app_default_telegram,
            width: 58.w,
            height: 58.w,
          ),
          15.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text: item.name ?? "",
                fontSize: 16.w,
                color: AppColor.color_27d4d0,
                maxLines: 1,
              ),
              5.verticalSpace,
              TextView(
                text: item.link ?? "",
                fontSize: 12.w,
                color: AppColor.color_666666,
                maxLines: 1,
              ),
            ],
          ),
          const Spacer(),
          Icon(
            Icons.arrow_forward_ios,
            size: 12.w,
            color: AppColor.color_666666,
          ),
        ],
      ),
    );
  }
}
