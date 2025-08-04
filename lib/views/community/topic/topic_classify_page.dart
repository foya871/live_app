import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/views/community/topic/topic_classify_page_controller.dart';
import 'package:live_app/views/community/topic/topic_list_page.dart';

class TopicClassifyPage extends GetView<TopicClassifyPageController> {
  const TopicClassifyPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
        titleSpacing: 0,
        title: Text(
          '话题广场',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.color_282828,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ),
      );

  _buildTabBar() {
    const indicatorColor = COLOR.color_27d4d0;
    const selectedColor = COLOR.color_27d4d0;
    const unselectedColor = COLOR.color_666666;
    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w500,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 14.w,
    );
    return Container(
      alignment: Alignment.centerLeft,
      height: 35.w,
      child: TabBar(
        controller: controller.tabController,
        tabAlignment: TabAlignment.start,
        indicatorColor: indicatorColor,
        indicatorPadding: EdgeInsets.only(bottom: 0.w),
        labelPadding: EdgeInsets.only(right: 35.w),
        dividerHeight: 0,
        overlayColor: MaterialStateProperty.all(Colors.transparent),
        isScrollable: true,
        indicator: EasyFixedIndicator(
          color: indicatorColor,
          width: 26.w,
          height: 2.w,
        ),
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        tabs: controller.tabs.map((e) {
          return Tab(
            child: Align(
              alignment: Alignment.topCenter,
              child: Text(e.name ?? ''),
            ),
          );
        }).toList(),
      ),
    ).marginOnly(left: 12.w);
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabs.map((v) {
        return initTemplate(
          v.dataType ?? 1,
        );
      }).toList(),
    );
  }

  Widget initTemplate(int type) {
    return TopicListPage(
      dataType: type,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          Obx(() {
            return controller.tabs.isNotEmpty
                ? _buildTabBar()
                : const SizedBox.shrink();
          }),
          Divider(
            height: 0.w,
            thickness: 1.w,
            color: COLOR.color_F0F0F0,
          ).marginOnly(top: 1.w, bottom: 20.w),
          Obx(() {
            return controller.tabs.isNotEmpty
                ? Expanded(
                    child: _buildTabBarView(),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
