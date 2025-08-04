import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bar/extend_transparent_app_bar.dart';
import '../../../components/base_page/base_error_widget.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import 'common/gold_tab.dart';
import 'common/vip_tab.dart';
import 'vip_wallet_page_2_controller.dart';

class VipWalletPage2 extends GetView<VipWalletPage2Controller> {
  const VipWalletPage2({super.key});

  Widget _buildTabBar() => TabBar(
        tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
        indicator: const BoxDecoration(),
        labelStyle: TextStyle(
          color: COLOR.black,
          fontSize: 18.w,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.color_767676,
          fontSize: 16.w,
        ),
        dividerColor: COLOR.transparent,
        dividerHeight: 0,
        indicatorWeight: 0,
        tabAlignment: TabAlignment.center,
      );

  AppBar _buildAppBar() => ExtendTransparentAppBar(
        title: _buildTabBar(),
        centerTitle: true,
        actions: [
          Text(
            '明细',
            style: TextStyle(
              color: COLOR.color_262626,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
          ).marginRight(12.w).onTap(() => Get.toNamed(Routes.vipGoldRecord)),
        ],
      );

  Widget _buildTabBarView({required double topHeight, required bool loading}) =>
      TabBarView(
        children: [
          loading
              ? const BaseLoadingWidget()
              : VipTab(controller.vipList, topHeight: topHeight).keepAlive,
          loading
              ? const BaseLoadingWidget()
              : GoldTab(controller.goldList, topHeight: topHeight).keepAlive,
        ],
      );

  Widget _buildBody(bool loading) {
    final appBar = _buildAppBar();
    final topHeight =
        appBar.preferredSize.height + ScreenUtil().statusBarHeight;
    return DefaultTabController(
      length: controller.tabs.length,
      initialIndex: controller.initTabIndex,
      child: Scaffold(
        backgroundColor: COLOR.color_F1F5FD,
        extendBodyBehindAppBar: true,
        appBar: appBar,
        body: _buildTabBarView(
          topHeight: topHeight,
          loading: loading,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => controller.obx(
        (_) => _buildBody(false),
        onLoading: _buildBody(true),
        onError: (error) => BaseErrorWidget(onTap: controller.fetchCards),
      );
}
