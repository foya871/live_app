import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';

import 'system_notice_detail_page_controller.dart';

class SystemNoticeDetailPage extends GetView<SystemNoticeDetailPageController> {
  const SystemNoticeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("系统通知详情")),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: controller.model.title ?? "",
            fontSize: 22.w,
            color: AppColor.color_474747,
            fontWeight: FontWeight.w500,
          ),
          12.verticalSpace,
          TextView(
            text: "公告时间：${Utils.dateFmtWith(controller.model.createdAt ?? "")}",
            fontSize: 12.w,
            color: AppColor.color_919192,
            fontWeight: FontWeight.w500,
          ),
          30.verticalSpace,
          TextView(
            text: controller.model.content ?? "",
            fontSize: 14.w,
            color: AppColor.color_919192,
          ),
        ],
      ).marginHorizontal(15.w),
    );
  }
}
