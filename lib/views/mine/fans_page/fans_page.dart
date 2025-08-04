import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/base_refresh/base_refresh_widget.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/attion_friend_bean.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/mine/fans_page/fans_refresh_controller.dart';
import 'package:live_app/views/mine/fans_page/uer_fans_controller.dart';

import 'fans_page_controller.dart';
import 'good_friend_controller.dart';

class FansPage extends GetView<FansPageController> {
  FansPageController logic = Get.find<FansPageController>();
  GoodFriendRefreshController goodFriendRefreshController =
      Get.put(GoodFriendRefreshController());
  UserFansRefreshController userFansRefreshController =
      Get.put(UserFansRefreshController());

  FansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: _buildBodyView(context),
    );
  }

  _buildBodyView(BuildContext context) {
    return Column(
      children: [
        _buildAppBarView(),
        _buildTabbar(),
        Expanded(child: buildBodyWidget(context)),
      ],
    );
  }

  Widget _buildTabbar() {
    return Theme(
        data: ThemeData(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent),
        child: TabBar(
          controller: controller.tabController,
          dividerHeight: 0,
          labelStyle: TextStyle(
            color: Color(0xFF27d4d0),
            fontSize: 14.w,
          ),
          indicatorColor: Color(0xFF27d4d0),
          unselectedLabelStyle: TextStyle(
            color: Color(0xFF666665),
            fontSize: 14.w,
          ),
          tabs: controller.tabsData
              .map((e) => Tab(
                    text: e,
                  ))
              .toList(),
          onTap: (index) {
            controller.fansCount.value = 0;
            controller.tabIndex.value = index;
          },
        ));
  }

  _buildAppBarView() {
    return AppBar(
      backgroundColor: AppColor.transparent,
      foregroundColor: AppColor.transparent,
      shadowColor: AppColor.transparent,
      centerTitle: true,
      title: Obx(() => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextView(
                text:
                    "${controller.tabsData[controller.tabIndex.value]}(${controller.fansCount.value})",
                fontSize: 16.w,
                color: Color(0xFF282828),
              ).onOpaqueTap(() => controller.tabIndex.value = 0),
            ],
          )),
    );
  }

  buildBodyWidget(BuildContext context) {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabsData.map((v) {
        return buildList(context, v);
      }).toList(),
    );
  }

  Widget buildList(BuildContext context, title) {
    if (title == "关注") {
      final controller = Get.find<FansRefreshController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, AttionFriendBean>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<AttionFriendBean>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => buildShortVideoCell(item)),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 8.w,
              crossAxisCount: 1,
              childAspectRatio: 173 / 30),
        ),
      );
    } else if (title == "好友") {
      final controller = Get.find<GoodFriendRefreshController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, AttionFriendBean>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<AttionFriendBean>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => buildShortVideoCell(item)),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 8.w,
              crossAxisCount: 1,
              childAspectRatio: 173 / 30),
        ),
      );
    } else if (title == "粉丝") {
      final controller = Get.find<UserFansRefreshController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, AttionFriendBean>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<AttionFriendBean>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => buildShortVideoCell(item)),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 8.w,
              crossAxisCount: 1,
              childAspectRatio: 173 / 30),
        ),
      );
    }

    return Container();
  }

  Widget buildShortVideoCell(AttionFriendBean item) {
    return Container(
      height: 68.w,
      decoration: const BoxDecoration(
          border:
              Border(bottom: BorderSide(color: Colors.black12, width: 0.5))),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            alignment: Alignment.center,
            width: 45.w,
            height: 45.w,
            child: Stack(
              children: [
                CircleImage(
                  url: "${item.logo}",
                  size: 40.w,
                  fit: BoxFit.cover,
                ),
                Positioned(
                    right: 4.w,
                    bottom: 4.w,
                    child: Icon(
                      Icons.check_circle,
                      color: const Color(0xFFFF0331),
                      size: 9.w,
                    ))
              ],
            ),
          ),
          SizedBox(width: 6.w),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        item.nickName ?? "",
                        maxLines: 2,
                        style: TextStyle(fontSize: 12.w, color: Colors.black),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(
                        width: 6.w,
                      ),
                      Align(
                        child: Container(
                          width: 36.w,
                          height: 20.w,
                          padding: EdgeInsets.only(right: 6.w),
                          alignment: Alignment.centerRight,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                    AppImagePath.mine_mine_head_female)),
                          ),
                          child: Text(
                            "${item.age ?? 0}",
                            style:
                                TextStyle(fontSize: 12.w, color: Colors.white),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                    ],
                  ),
                  if (item.userTags?.isNotEmpty == true) SizedBox(height: 4.w),
                  if (item.userTags?.isNotEmpty == true)
                    SizedBox(
                      width: 140.w,
                      child: Text(
                        item.userTags!.join(' '),
                        style: TextStyle(
                            fontSize: 13.w, color: COLOR.color_f75159),
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                ],
              ),
            ],
          )),
          // Container(
          //   width: 50.w,
          //   height: 22.w,
          //   alignment: Alignment.center,
          //   decoration: BoxDecoration(
          //       borderRadius: BorderRadius.all(Radius.circular(22.w)),
          //       border: Border.all(color: Color(0xFF27d4d0))),
          //   child: Text(
          //     "回关",
          //     style: TextStyle(fontSize: 13.w, color: Color(0xFF27d4d0)),
          //     overflow: TextOverflow.ellipsis,
          //   ),
          // ),
        ],
      ),
    ).onTap(() => Get.toUserMainHome(item.userId ?? 0));
  }
}
