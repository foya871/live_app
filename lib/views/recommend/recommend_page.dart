import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/extension.dart';
import '../planet/ai/common/ai_entry_fab_wrapper.dart';
import 'rc_view.dart';
import 'recommend_page_controller.dart';

class RecommendPage extends GetView<RecommendPageController> {
  const RecommendPage({super.key});

  // _buildTabBar() {
  //   const indicatorColor = COLOR.color_27d4d0;
  //   const selectedColor = COLOR.color_27d4d0;
  //   const unselectedColor = COLOR.color_262626;

  //   return SizedBox(
  //     width: double.infinity,
  //     child: TabBar(
  //       controller: controller.tabController,
  //       tabAlignment: TabAlignment.center,
  //       indicatorColor: indicatorColor,
  //       labelPadding: EdgeInsets.only(right: 20.w),
  //       labelStyle:
  //           kTextStyle(selectedColor, fontsize: 20.w, weight: FontWeight.bold),
  //       unselectedLabelStyle: kTextStyle(unselectedColor,
  //           fontsize: 16.w, weight: FontWeight.bold),
  //       dividerHeight: 0,
  //       overlayColor: MaterialStateProperty.all(Colors.transparent),
  //       isScrollable: true,
  //       indicator:
  //           EasyFixedIndicator(color: indicatorColor, width: 20.w, height: 3.w),
  //       tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
  //     ),
  //   );
  // }

  _buildAppBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(44.w),
      child: AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        backgroundColor: COLOR.transparent,
        titleSpacing: 0,
        leadingWidth: 0,
        leading: const SizedBox.shrink(),
        centerTitle: true,
        // automaticallyImplyLeading: false,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromRGBO(39, 212, 208, 0.55),
                Color.fromRGBO(216, 216, 216, 0),
              ],
            ),
          ),
        ),
        actions: [
          Image.asset(
            AppImagePath.community_search,
            width: 18.w,
            height: 18.w,
          )
              .marginOnly(right: 12.w)
              .onOpaqueTap(() => Get.toNamed(Routes.searchHome)),
        ],
        title: TextView(
          text: "首页",
          fontSize: 16.w,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: AiEntryFabWrapper(
        controller: controller.aiButtonController,
        child: const RcView(),
      ),
    );
  }

  // _buildBodyView() {
  //   return TabBarView(
  //     controller: controller.tabController,
  //     children: const [
  //       RcView(),
  //       RankView(),
  //     ],
  //   );
  // }
}
