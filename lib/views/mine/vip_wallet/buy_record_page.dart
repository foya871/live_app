import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/mine/record_model.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/vip_utils.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../utils/utils.dart';
import 'buy_record_page_controller.dart';

class BuyRecordPage extends GetView<BuyRecordPageController> {
  const BuyRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('明细')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpDatas(isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpDatas(isRefresh: false);
      },
      child: Column(
        children: [
          _buildUserInfoView(),
          Expanded(
              child: PagedListView.separated(
            pagingController: controller.pagingControllers,
            padding: EdgeInsets.symmetric(vertical: 20.w),
            builderDelegate: PagedChildBuilderDelegate<RecordModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) =>
                  _buildRecordItemView(value),
            ),
            separatorBuilder: (context, index) => Divider(
              height: 1.w,
              color: AppColor.color_F0F0F0,
              thickness: 0,
            ),
          )),
        ],
      ).paddingHorizontal(12.w),
    );
  }

  _buildUserInfoView() {
    return AppBgView(
      height: 74.w,
      radius: 12.w,
      imagePath: AppImagePath.mine_vip_buy_record_bg,
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          Obx(() => ImageView(
                src: controller.userService.user.logo ?? "",
                width: 42.w,
                height: 42.w,
                borderRadius: BorderRadius.circular(21.w),
                defaultPlace: AppImagePath.app_default_avatar,
              )),
          10.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Obx(() => TextView(
                        text: "${controller.userService.user.nickName}",
                        fontSize: 14.w,
                        color: AppColor.white,
                      )),
                  4.horizontalSpace,
                  Obx(() => VipUtils.getVipView(
                        true,
                        controller.userService.user.vipType ?? 0,
                        expiredVip:
                            controller.userService.user.expiredVip ?? "",
                      )),
                ],
              ),
              4.verticalSpace,
              Obx(() => VipUtils.isVip(controller.userService.user.vipType ?? 0,
                      expiredVip: controller.userService.user.expiredVip ?? "")
                  ? TextView(
                      text:
                          "${Utils.dateFmtWith(controller.userService.user.expiredVip ?? "")} 到期",
                      fontSize: 12.w,
                      color: AppColor.white,
                    )
                  : const SizedBox.shrink()),
            ],
          ),
          const Spacer(),
          Obx(() => AppBgView(
                width: 68.w,
                height: 28.w,
                radius: 14.w,
                backgroundColor: AppColor.color_ffffb3.withValues(alpha: 0.7),
                text: VipUtils.isVip(controller.userService.user.vipType ?? 0,
                        expiredVip:
                            controller.userService.user.expiredVip ?? "")
                    ? "续费"
                    : "开通",
                textSize: 12.w,
                textColor: AppColor.color_ff9372,
                onTap: () => Get.back(),
              )),
        ],
      ),
    );
  }

  _buildRecordItemView(RecordModel item) {
    String mark = item.mark == 1 ? "+" : "-";
    String trade = "";
    trade = item.currencyType == 1
        ? "$mark¥${(item.amount ?? 0).toStringAsFixed(2)}"
        : "$mark${(item.amount ?? 0).toStringAsFixed(2)}金币";
    trade = (item.deductAmount ?? 0) > 0
        ? "$mark ${(item.deductAmount ?? 0).toStringAsFixed(2)}钻石"
        : trade;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
            text: item.title ?? "",
            fontSize: 15.w,
            color: AppColor.color_333333),
        Row(
          children: [
            TextView(
                text: controller.getPayType(item.payType ?? 0),
                fontSize: 12.w,
                color: AppColor.color_B0B0B0),
            const Spacer(),
            TextView(text: trade, fontSize: 18.w, color: AppColor.color_333333),
          ],
        ),
        Row(
          children: [
            TextView(
                text: Utils.dateFmt(
                  item.createdAt ?? "",
                  ['yyyy', '.', 'mm', '.', 'dd', ' ', 'HH', ':', 'nn'],
                ),
                fontSize: 12.w,
                color: AppColor.color_B0B0B0),
            const Spacer(),
            TextView(
                text:
                    "金币：${item.goldSurplus ?? 0} 钻石：${item.diamondSurplus ?? 0}",
                fontSize: 12.w,
                color: AppColor.color_B0B0B0),
          ],
        ),
        12.verticalSpace,
      ],
    );
  }
}
