import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/model/check_in/reward_details_model.dart';
import 'package:live_app/utils/utils.dart';

import 'reward_details_page_controller.dart';

class RewardDetailsPage extends GetView<RewardDetailsPageController> {
  const RewardDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('奖励明细')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingControllers,
        padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 15.w),
        builderDelegate: PagedChildBuilderDelegate<RewardDetailsModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildItemView(value),
        ),
        separatorBuilder: (context, index) => 10.verticalSpace,
      ),
    );
  }

  _buildItemView(RewardDetailsModel item) {
    final gifts = item.giftList ?? [];
    var reward1 = "";
    var reward2 = "";
    if (gifts.isNotEmpty) {
      reward1 = "${gifts.first.giftName ?? ""}*${gifts.first.giftNum ?? 0}";
    }
    if (gifts.length > 1) {
      reward2 = "${gifts.last.giftName ?? ""}*${gifts.last.giftNum ?? 0}";
    }
    return Column(
      children: [
        14.verticalSpace,
        Row(
          children: [
            TextView(
              text: item.rewardName ?? "",
              fontSize: 15.w,
              color: AppColor.color_333333,
            ),
            const Spacer(),
            TextView(
              text: reward1,
              fontSize: 15.w,
              color: AppColor.color_333333,
            ),
          ],
        ),
        10.verticalSpace,
        Row(
          children: [
            TextView(
              text: Utils.dateFmt(item.rewardTime ?? "", [
                'yyyy',
                '.',
                'mm',
                '.',
                'dd',
                ' ',
                'hh',
                ':',
                'nn',
                ':',
                'ss'
              ]),
              fontSize: 12.w,
              color: AppColor.color_B0B0B0,
            ),
            const Spacer(),
            TextView(
              text: reward2,
              fontSize: 12.w,
              color: AppColor.color_B0B0B0,
            ),
          ],
        ),
        12.verticalSpace,
        Container(width: 1.w, color: AppColor.color_F0F0F0),
      ],
    );
  }
}
