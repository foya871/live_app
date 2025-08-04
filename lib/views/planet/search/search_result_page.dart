import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/model/search/search_user_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/list/community_cell.dart';

import '../../../components/no_more/no_more.dart';
import 'common/search_title_view.dart';
import 'search_result_page_controller.dart';

class SearchResultPage extends GetView<SearchResultPageController> {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_FEFEFE,
      appBar: AppBar(
        backgroundColor: AppColor.color_FEFEFE,
        title: _buildTitleView(),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(32.w),
          child: _buildTabBar(),
        ),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: controller.tabs.map((e) {
          return _buildTabBarView(e.item2);
        }).toList(),
      ),
    );
  }

  _buildTitleView() {
    return SearchTitleView(
        controller: controller.searchController,
        onTap: (keyWord) {
          if (keyWord.isEmpty) {
            showToast('请输入搜索内容');
            return;
          }
          controller.searchHistoryState.addSearchHistory(keyWord);
          controller.startSearch(
              isRefresh: true,
              tabIndex: controller.tabs[controller.tabController.index].item2);
        });
  }

  _buildTabBar() {
    return Container(
      alignment: Alignment.centerLeft,
      child: TabBar(
        controller: controller.tabController,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        tabs: controller.tabs.map((e) => Tab(text: e.item1)).toList(),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        dividerHeight: 0,
        labelColor: AppColor.black,
        unselectedLabelColor: AppColor.color_b9b9b9,
        labelStyle: TextStyle(fontSize: 13.w, fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontSize: 13.w),
        indicatorColor: AppColor.color_24d4d0,
      ),
    );
  }

  Widget _buildTabBarView(int tabIndex) {
    return EasyRefresh(
        controller: controller.refreshController,
        refreshOnStart: true,
        onRefresh: () async {
          controller.startSearch(isRefresh: true, tabIndex: tabIndex);
        },
        onLoad: () async {
          controller.startSearch(isRefresh: false, tabIndex: tabIndex);
        },
        child: tabIndex == 0
            ? PagedListView.separated(
                pagingController: controller.pagingControllerAnchors,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                builderDelegate: PagedChildBuilderDelegate<SearchUserModel>(
                  firstPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  newPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, value, index) =>
                      _buildAnchorItemView(value, index),
                ),
                separatorBuilder: (context, index) => 10.verticalSpace,
              ).keepAlive
            : PagedListView.separated(
                pagingController:
                    controller.pagingControllerDynamics[tabIndex]!,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                addAutomaticKeepAlives: true,
                builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
                  firstPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  newPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, value, index) =>
                      CommunityCell(model: value),
                ),
                separatorBuilder: (context, index) => 10.verticalSpace,
              ).keepAlive);
  }

  _buildAnchorItemView(SearchUserModel item, int index) {
    var isAttention = (item.attention ?? false).obs;
    return Container(
      height: 100.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        children: [
          ImageView(
            src: item.logo ?? "",
            width: 40.w,
            height: 40.w,
            borderRadius: BorderRadius.circular(20.w),
          ).onOpaqueTap(() {
            final userId = item.userId;
            if (userId == null) return;
            Get.toUserMainHome(userId);
          }),
          6.horizontalSpace,
          TextView(
            text: item.nickName ?? '',
            color: AppColor.black,
            fontSize: 12.w,
          ),
          const Spacer(),
          ImageView(
            src: AppImagePath.community_chat,
            width: 62.w,
            height: 22.w,
          ).onOpaqueTap(() {
            Get.toChatPrivateMessage(item.userId ?? 0);
          }),
          10.horizontalSpace,
          Obx(() => ImageView(
                src: isAttention.value
                    ? AppImagePath.community_attention
                    : AppImagePath.community_attention_no,
                width: 50.w,
                height: 22.w,
              ).onOpaqueTap(() {
                LoadingView.singleton.wrap(
                    context: Get.context!,
                    asyncFunction: () async {
                      final response = await Api.communityAttention(
                        toUserId: item.userId ?? 0,
                        isAttention: isAttention.value,
                      );
                      if (response) {
                        isAttention.value = !isAttention.value;
                      }
                    });
              })),
        ],
      ).onOpaqueTap(() => Get.toChatPrivateMessage(item.userId!)),
    );
  }
}
