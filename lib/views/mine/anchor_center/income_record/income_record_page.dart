import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/rich_text_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/model/mine/record_model.dart';
import 'package:live_app/model/mine/withdraw_record_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../routes/routes.dart';
import 'income_record_page_controller.dart';

class IncomeRecordPage extends GetView<IncomeRecordPageController> {
  const IncomeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_FEFEFE,
      appBar: AppBar(title: const Text('收益记录')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            _buildHeader().sliver,
            _buildTabBar(),
          ];
        },
        body: TabBarView(
          controller: controller.tabController,
          children: [
            _buildIncomeView().keepAlive,
            _buildWithdrawView().keepAlive,
          ],
        ));
  }

  Widget _buildHeader() {
    return AppBgView(
      radius: 12.w,
      backgroundColor: AppColor.color_eafafb,
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => TextView(
                          text:
                              '${controller.incomeStat.value.totalIncome ?? 0.0}',
                          color: AppColor.color_262626,
                          fontSize: 26.w,
                          fontWeight: FontWeight.w500,
                        )),
                    5.verticalSpace,
                    TextView(
                      text: '累计收益',
                      color: AppColor.color_b9b9b9,
                      fontSize: 12.w,
                    ),
                    8.verticalSpace,
                  ],
                ),
              ),
              AppBgView(
                width: 70.w,
                height: 30.w,
                radius: 15.w,
                backgroundColor: AppColor.color_27d4d0,
                child: TextView(
                  text: "提现",
                  color: AppColor.white,
                  fontSize: 12.w,
                ),
                onTap: () {
                  Get.toNamed(Routes.anchorWithdraw);
                },
              ),
            ],
          ),
          Container(
            height: 1.w,
            color: AppColor.white,
          ),
          Obx(() => Row(
                children: [
                  Expanded(
                      flex: 1,
                      child: _buildHeadItemView(
                          '${controller.incomeStat.value.todayIncome ?? 0.0}',
                          '今日收益')),
                  Container(width: 1.w, color: AppColor.white),
                  Expanded(
                      flex: 1,
                      child: _buildHeadItemView(
                          '${controller.incomeStat.value.lastSevenDayIncome ?? 0.0}',
                          '近7日收益')),
                  Container(width: 1.w, color: AppColor.white),
                  Expanded(
                      flex: 1,
                      child: _buildHeadItemView(
                          '${controller.incomeStat.value.gold ?? 0.0}',
                          '可提现收益')),
                ],
              )),
        ],
      ),
    );
  }

  _buildHeadItemView(String count, String title) {
    return Column(
      children: [
        5.verticalSpace,
        TextView(
          text: count,
          color: AppColor.color_262626,
          fontSize: 18.w,
          fontWeight: FontWeight.w500,
        ),
        2.verticalSpace,
        TextView(
          text: title,
          color: AppColor.color_b9b9b9,
          fontSize: 12.w,
        ),
        4.verticalSpace,
      ],
    );
  }

  SliverAppBar _buildTabBar() {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      pinned: true,
      backgroundColor: AppColor.color_FEFEFE,
      title: Row(
        children: [
          Expanded(
              child: TabBar(
            controller: controller.tabController,
            tabs: controller.tabs,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerHeight: 0,
            labelColor: AppColor.color_27d4d0,
            unselectedLabelColor: AppColor.color_666666,
            indicator: EasyFixedIndicator(
              width: 25.w,
              height: 2,
              color: AppColor.color_27d4d0,
            ),
            labelStyle: TextStyle(fontSize: 14.w),
            unselectedLabelStyle: TextStyle(fontSize: 14.w),
          )),
          TextView(
            text: "提现规则",
            color: AppColor.color_858585,
            fontSize: 12.w,
            decorationColor: AppColor.color_858585,
            decoration: TextDecoration.underline,
          ).onTap(() {
            showAlertDialog(
              Get.context!,
              title: "提现规则",
              content: RichTextView(
                text: "绑定提现渠道\n\n"
                    "绑定您的提现方式（支付宝账号/USD地址），因绑定提现凡是有误造成未收到提现金额，平台不予赔偿\n\n"
                    "提现金额要求\n\n"
                    "输入您的提现金额，单次需满200元以上，支付宝提现需扣除5%手续费\n\n"
                    "提现时间和到账时间\n\n"
                    "工作日北京时间：早上10点-晚上20点可以提现\n"
                    "到账时间：24小时内到账\n"
                    "周五发起提现，下周一到账\n"
                    "周一到周四提现，次日到账",
                specifyTexts: const ['绑定提现渠道', '提现金额要求', '提现时间和到账时间'],
                style: TextStyle(
                  fontSize: 14.w,
                  color: AppColor.color_919192,
                ),
                highlightStyle: TextStyle(
                  fontSize: 14.w,
                  color: AppColor.black,
                ),
              ),
              leftText: "关闭",
              rightBgColor: AppColor.color_27d4d0,
              showRightImageBg: false,
              rightText: "分享",
              onRightButton: () => Get.toShare(),
            );
          }),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(2.w),
        child: Container(
          height: 1.w,
          color: AppColor.color_F0F0F0,
        ),
      ),
    );
  }

  Widget _buildIncomeView() {
    return EasyRefresh(
      controller: EasyRefreshController(),
      refreshOnStart: true,
      onRefresh: () => controller.getIncomeData(isRefresh: true),
      onLoad: () => controller.getIncomeData(isRefresh: false),
      child: PagedListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        pagingController: controller.pagingControllersIncome,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<RecordModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildIncomeItemView(value),
        ),
        separatorBuilder: (context, index) => Container(
          height: 1.w,
          color: AppColor.color_F0F0F0,
        ),
      ),
    );
  }

  Widget _buildWithdrawView() {
    return EasyRefresh(
      controller: EasyRefreshController(),
      refreshOnStart: true,
      onRefresh: () => controller.getWithdrawData(isRefresh: true),
      onLoad: () => controller.getWithdrawData(isRefresh: false),
      child: PagedListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        pagingController: controller.pagingControllersWithdraw,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<WithdrawRecordModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildWithdrawItemView(value),
        ),
        separatorBuilder: (context, index) => Container(
          height: 1.w,
          color: AppColor.color_F0F0F0,
        ),
      ),
    );
  }

  _buildIncomeItemView(RecordModel item) {
    return Row(
      children: [
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(
              text: "${item.ownerNickName}",
              color: AppColor.color_333333,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            3.verticalSpace,
            TextView(
              text: "${item.title}",
              color: AppColor.color_333333,
              fontSize: 14.w,
            ),
            // 2.verticalSpace,
            // TextView(
            //     text: "连线时间：${Utils.convertSeconds(item.callDuration ?? 0)}",
            //     color: AppColor.color_B0B0B0,
            //     fontSize: 12.w),
          ],
        )),
        Column(
          children: [
            TextView(
              text: "${item.mark == 1 ? "+" : "-"}${item.amount ?? 0}金币",
              color: AppColor.color_FFBD78,
              fontSize: 16.w,
              fontWeight: FontWeight.w600,
            ),
            if ((item.deductAmount ?? 0) != 0)
              TextView(
                text:
                    "${item.mark == 1 ? "+" : "-"}${item.deductAmount ?? 0}钻石",
                color: AppColor.color_27d4d0,
                fontSize: 16.w,
                fontWeight: FontWeight.w600,
              ),
          ],
        )
      ],
    ).paddingOnly(top: 12.w, bottom: 8.w);
  }

  _buildWithdrawItemView(WithdrawRecordModel item) {
    return Row(
      children: [
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(
              text: "提现到"
                  "${item.payType == 0 ? '余额' : item.payType == 1 ? '支付宝' : item.payType == 2 ? '微信' : item.payType == 3 ? '云闪付' : 'USDT'}: "
                  "${item.money ?? 0}元",
              color: AppColor.color_333333,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            10.verticalSpace,
            TextView(
              text: Utils.dateFmt(item.createdAt ?? ''),
              color: AppColor.color_B0B0B0,
              fontSize: 12.w,
            ),
          ],
        )),
        TextView(
          text: "提现${item.status == 1 ? '中' : item.status == 2 ? '成功' : '失败'}",
          color: AppColor.color_27d4d0,
          // color: AppColor.color_B0B0B0,
          fontSize: 12.w,
        ),
      ],
    ).paddingOnly(top: 12.w, bottom: 8.w);
  }
}
