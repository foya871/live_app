import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/anchor/call_record_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';

import '../../../../assets/app_color.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import 'call_record_page_controller.dart';

class CallRecordPage extends GetView<CallRecordPageController> {
  const CallRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('1v1通话记录')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () => controller.getHttpCallRecords(isRefresh: true),
      onLoad: () => controller.getHttpCallRecords(isRefresh: false),
      child: PagedListView.separated(
        pagingController: controller.pagingControllers,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<CallRecordModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildRecordItemView(value),
        ),
        separatorBuilder: (context, index) => Container(
          height: 1.w,
          color: AppColor.color_F0F0F0,
        ),
      ),
    );
  }

  Widget _buildRecordItemLeft(CallRecordModel item) => IntrinsicHeight(
        child: Row(
          spacing: 12.w,
          children: [
            ImageView(
              src: item.coverImg ?? '',
              width: 76.w,
              height: 114.w,
              borderRadius: BorderRadius.circular(8.w),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6.w,
                  children: [
                    TextView(
                      text: item.nickName ?? '',
                      color: AppColor.color_333333,
                      fontSize: 15.w,
                      fontWeight: FontWeight.w600,
                    ),
                    TextView(
                      text: controller.userService.isBlogger
                          ? (item.userTags ?? [])
                              .join(' ') // 假设 userTags 是 List<String>
                          : '${item.age} ${item.showFace == true ? "露脸" : "不露脸"} ${item.job}',
                      color: AppColor.color_27d4d0,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w600,
                    ),
                    TextView(
                      text:
                          '${item.payType == 1 ? "按分钟收费" : ""}${item.unitPrice ?? 0}金币/分钟',
                      color: AppColor.color_FDA836,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                TextView(
                  text: '连线时长 ${Utils.convertSeconds(item.callDuration ?? 0)}',
                  color: AppColor.color_B0B0B0,
                  fontSize: 12.w,
                  maxLines: 1,
                ),
              ],
            )
          ],
        ),
      );

  Widget _buildRecordItemRight(CallRecordModel item) {
    final symbol = switch (item.type) {
      1 => '+',
      2 => '-',
      _ => '',
    };
    return Column(
      spacing: 6.3.w,
      children: [
        ImageView(
          src: AppImagePath.mine_anchor_look_he_home,
          width: 90.w,
          height: 30.w,
        ).onOpaqueTap(() => Get.toUserMainHome(item.userId ?? 0)),
        TextView(
          text: '$symbol${item.amount ?? 0}金币',
          color: AppColor.color_FFBD78,
          fontSize: 16.w,
          fontWeight: FontWeight.w600,
        ),
        if (item.diamond != null && item.diamond != 0)
          TextView(
            text: '$symbol${item.diamond ?? 0}钻石',
            color: AppColor.color_27d4d0,
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          ),
      ],
    );
  }

  _buildRecordItemView(CallRecordModel item) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildRecordItemLeft(item),
        _buildRecordItemRight(item),
      ],
    ).paddingSymmetric(vertical: 12.w);
  }
}
