import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/list/community_cell.dart';

import '../../../model/anchor/anchor_hot_rank_model.dart';
import 'common/search_title_view.dart';
import 'search_home_page_controller.dart';

class SearchHomePage extends GetView<SearchHomePageController> {
  const SearchHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_FEFEFE,
      appBar: _buildHomeAppbarView(),
      body: _buildBodyView(),
    );
  }

  _buildHomeAppbarView() {
    return AppBar(
      backgroundColor: AppColor.color_FEFEFE,
      title: SearchTitleView(
        controller: controller.searchController,
        onTap: (keyWord) {
          if (keyWord.isEmpty) {
            showToast('请输入搜索内容');
            return;
          }
          controller.searchHistoryState.addSearchHistory(keyWord);
          Get.toSearchResult(keyWord);
        },
      ),
    );
  }

  /// 搜索首页
  _buildBodyView() {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          18.verticalSpace.sliver,

          ///搜索历史
          _buildSearchHistoryView().sliver,
          18.verticalSpace.sliver,

          ///分割线
          // _buildDividerView().sliver,
          // 18.verticalSpace.sliver,

          ///热门主播
          // _buildPopularAnchorsView().sliver,
          // 18.verticalSpace.sliver,

          ///分割线
          _buildDividerView().sliver,
          18.verticalSpace.sliver,

          ///购买排行榜
          Center(
            child: TextView(
              text: '购买排行榜',
              fontSize: 16.w,
              color: AppColor.color_282828,
              fontWeight: FontWeight.bold,
            ),
          ).sliver,
          // SliverAppBar(
          //   centerTitle: false,
          //   automaticallyImplyLeading: false,
          //   titleSpacing: 0,
          //   pinned: true,
          //   title: _buildPurchaseRankingsView(),
          // ),
        ];
      },
      body: TabBarView(
        controller: controller.tabController,
        children: controller.tabs.map((e) {
          return _buildPurchaseRankingsTabBarViewContentView(e.item2);
        }).toList(),
      ),
    );
  }

  /// 搜索历史
  Widget _buildSearchHistoryView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            TextView(
              text: '搜索历史',
              fontSize: 16.w,
              color: AppColor.color_282828,
              fontWeight: FontWeight.w600,
            ),
            const Spacer(),
            ImageView(
              src: AppImagePath.planet_search_delete_icon,
              width: 15.w,
              height: 16.w,
            ).onOpaqueTap(() {
              controller.searchHistoryState.clearSearchHistory();
            }),
            10.horizontalSpace,
          ],
        ),
        18.verticalSpace,
        Obx(() {
          final showAll = controller.showAllHistory.value;
          final screenWidth = Get.width - 30.w; // 屏幕宽度减去左右 margin
          final itemWidth = 100.w; // 假设每个搜索历史的宽度
          final spacing = 10.w; // 搜索历史之间的间距

          // 计算每行最多能放几个
          int itemsPerRow = (screenWidth / (itemWidth + 10.w)).floor();

          // 计算总共有多少行
          int totalRows =
              (controller.searchHistoryState.searchHistory.length / itemsPerRow)
                  .ceil();

          // 计算应该展示的搜索历史条数
          int maxItems = showAll
              ? controller.searchHistoryState.searchHistory.length
              : (itemsPerRow * 2); // 最多显示 2 行

          // 取前 maxItems 个数据
          final items = controller.searchHistoryState.searchHistory
              .take(maxItems)
              .toList();

          return Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: spacing,
              runSpacing: 10.w,
              alignment: WrapAlignment.start,
              children: [
                ...items.map((e) => IntrinsicWidth(
                      child: AppBgView(
                        height: 26.w,
                        padding: EdgeInsets.symmetric(horizontal: 18.w),
                        radius: 15.w,
                        backgroundColor: AppColor.color_eafafb,
                        text: e,
                        textSize: 12.w,
                        textColor: AppColor.color_24d4d0,
                        onTap: () {
                          controller.searchHistoryState.addSearchHistory(e);
                          Get.toSearchResult(e);
                        },
                      ),
                    )),

                ///计算这个行剩余宽度
                // (screenWidth - (itemWidth + spacing) * itemsPerRow)
                //     .horizontalSpace,
                if (totalRows > 2) ...[
                  Obx(() => Icon(
                        controller.showAllHistory.value
                            ? Icons.keyboard_arrow_up_outlined
                            : Icons.keyboard_arrow_down_outlined,
                        size: 26.w,
                        color: AppColor.color_BCBCBC,
                      ).onOpaqueTap(() {
                        controller.showAllHistory.toggle();
                      })),
                ],
              ],
            ),
          );
        }),
      ],
    ).marginHorizontal(15.w);
  }

  /// 热门主播
  Widget _buildPopularAnchorsView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            TextView(
              text: '热门主播',
              fontSize: 16.w,
              color: AppColor.color_282828,
              fontWeight: FontWeight.w600,
            ),
            const Spacer(),
            Row(
              children: [
                TextView(
                  text: '查看更多',
                  fontSize: 12.w,
                  color: AppColor.black,
                ),
                5.horizontalSpace,
                Icon(
                  Icons.arrow_forward_ios,
                  size: 12.w,
                  color: AppColor.black,
                ),
              ],
            ).onOpaqueTap(() {
              Get.toNamed(Routes.anchorPopularity);
            }),
          ],
        ),
        18.verticalSpace,
        SizedBox(
          height: 100.w,
          child: Obx(() => ListView.separated(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.zero,
                itemCount: controller.popularAnchor.length,
                itemBuilder: (context, index) {
                  return _buildPopularAnchorsItemView(
                      controller.popularAnchor[index]);
                },
                separatorBuilder: (context, index) => 10.horizontalSpace,
              )),
        ),
      ],
    ).marginHorizontal(15.w);
  }

  /// 热门主播 item
  _buildPopularAnchorsItemView(AnchorHotRankModel item) {
    return Column(
      children: [
        ImageView(
          src: item.logo ?? "",
          width: 70.w,
          height: 70.w,
          borderRadius: BorderRadius.circular(35.w),
          defaultPlace: AppImagePath.app_default_avatar,
        ),
        5.verticalSpace,
        TextView(
          text: item.nickName ?? "",
          fontSize: 14.w,
          color: AppColor.color_333333,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ).onTap(() => Get.toUserMainHome(item.userId ?? 0));
  }

  /// 购买排行榜
  Widget _buildPurchaseRankingsView() {
    return TabBar(
      controller: controller.tabController,
      tabs: controller.tabs.map((e) => Tab(text: e.item1)).toList(),
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      dividerHeight: 0,
      labelColor: AppColor.black,
      unselectedLabelColor: AppColor.color_b9b9b9,
      labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontSize: 14.w),
      indicatorColor: AppColor.color_24d4d0,
    );
  }

  Widget _buildPurchaseRankingsTabBarViewContentView(int tabIndex) {
    return EasyRefresh.builder(
      controller: controller.refreshController,
      onRefresh: () async {
        controller.getBuyRank(isRefresh: true, tabIndex: tabIndex);
      },
      onLoad: () async {
        controller.getBuyRank(isRefresh: false, tabIndex: tabIndex);
      },
      childBuilder: (context, physics) {
        return PagedListView.separated(
          physics: physics,
          pagingController: controller.pagingControllerDynamics[tabIndex]!,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) => CommunityCell(model: value),
          ),
          // separatorBuilder: (context, index) => _buildDividerView(),
          separatorBuilder: (context, index) => 10.verticalSpace,
        );
      },
    );
  }

  Widget _buildDividerView() {
    return Container(height: 6.w, color: AppColor.color_F7F7F7);
  }
}
