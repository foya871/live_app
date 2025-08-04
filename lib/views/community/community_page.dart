import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../generate/app_image_path.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/extension.dart';
import '../planet/ai/common/ai_entry_fab_wrapper.dart';
import 'community_attention_page.dart';
import 'community_featured_page.dart';
import 'community_new_page.dart';
import 'community_page_controller.dart';
import 'record/audio_player_screen_controller.dart';
import 'release/community_release_view.dart';

class CommunityPage extends GetView<CommunityPageController> {
  const CommunityPage({super.key});

  _buildAppBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(55.w),
      child: AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        backgroundColor: COLOR.transparent,
        titleSpacing: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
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
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '反馈',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: COLOR.color_262626,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ).marginOnly(left: 12.w).onOpaqueTap(() {
              Get.toNamed(Routes.feedback);
            }),
            Expanded(
              child: _buildTabBar(),
            ),
            Image.asset(
              AppImagePath.community_search,
              width: 18.w,
              height: 18.w,
            )
                .marginOnly(right: 12.w)
                .onOpaqueTap(() => Get.toNamed(Routes.searchHome)),
          ],
        ),
      ),
    );
  }

  _buildTabBar() {
    return SizedBox(
      height: 32.w,
      child: TabBar(
        controller: controller.tabController,
        indicatorColor: COLOR.color_27d4d0,
        dividerHeight: 0,
        isScrollable: true,
        tabAlignment: TabAlignment.center,
        labelColor: COLOR.color_27d4d0,
        unselectedLabelColor: COLOR.color_262626,
        labelStyle: TextStyle(
          fontSize: 20.w,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
        indicator: EasyFixedIndicator(
          color: COLOR.color_27d4d0,
          width: 20.w,
          height: 3.w,
        ),
        tabs: controller.tabs,
      ),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: const <Widget>[
        CommunityAttentionPage(),
        CommunityFeaturedPage(),
        CommunityNewPage(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Get.put(AudioPlayerScreenController());
    controller.screenWidth.value = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: _buildAppBar(),
      floatingActionButton: CommunityReleaseView(),
      body: AiEntryFabWrapper(
        controller: controller.aiButtonController,
        bottom: 120.w,
        child: _buildTabBarView(),
      ),
    );
  }
}
