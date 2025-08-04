import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/views/community/list/community_list_page.dart';
import 'package:live_app/views/community/release/community_release_dialog.dart';
import 'package:live_app/views/community/topic/topic_detail_page_controller.dart';

class TopicDetailPage extends GetView<TopicDetailPageController> {
  const TopicDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
        titleSpacing: 0,
        title: Text(
          '话题',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.color_282828,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ),
      );

  _buildHead() {
    return Obx(() {
      return Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '#${controller.communityTopic.value.name}',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 18.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        '${Utils.numFmt(controller.communityTopic.value.fakeWatchTimes ?? 0)}次浏览',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: COLOR.color_b9b9b9,
                        ),
                      ),
                      Text(
                        '·',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: COLOR.color_b9b9b9,
                        ),
                      ),
                      Text(
                        '${Utils.numFmt(controller.communityTopic.value.participate ?? 0)} 人参与子',
                        style: TextStyle(
                          color: COLOR.color_b9b9b9,
                          fontSize: 12.w,
                        ),
                      ),
                    ],
                  ).marginOnly(top: 2.w),
                ],
              ),
              CommunityReleaseDialog(),
            ],
          ).marginOnly(left: 12.w, top: 15.w, right: 12.w),
          Divider(
            color: COLOR.color_f7f7f7,
            thickness: 6.w,
            height: 0.w,
          ).marginOnly(top: 30.w, bottom: 14.w),
        ],
      ).sliver;
    });
  }

  _buildTabBar() {
    const indicatorColor = COLOR.color_27d4d0;
    const selectedColor = COLOR.black;
    const unselectedColor = COLOR.color_b9b9b9;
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
      height: 22.w,
      child: TabBar(
        controller: controller.tabController,
        tabAlignment: TabAlignment.start,
        indicatorColor: indicatorColor,
        indicatorPadding: EdgeInsets.only(bottom: 0.w),
        labelPadding: EdgeInsets.only(right: 25.w),
        dividerHeight: 0,
        overlayColor: MaterialStateProperty.all(Colors.transparent),
        isScrollable: true,
        indicator: EasyFixedIndicator(
          color: indicatorColor,
          width: 22.w,
          height: 3.w,
        ),
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        tabs: controller.tabs.map((e) {
          return Tab(
            child: Align(
              alignment: Alignment.topCenter,
              child: Text(e),
            ),
          );
        }).toList(),
      ),
    ).marginOnly(left: 12.w, bottom: 18.w).sliver;
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: const <Widget>[
        CommunityListPage(
          dataType: 1,
        ),
        CommunityListPage(
          dataType: 1,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            _buildHead(),
            _buildTabBar(),
          ];
        },
        body: _buildTabBarView(),
      ),
    );
  }
}
