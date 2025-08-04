import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/anchor/anchor_hot_rank_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import 'popular_anchor_page_controller.dart';

class PopularAnchorPage extends GetView<PopularAnchorPageController> {
  const PopularAnchorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('热门1v1主播(TOP100)')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getPopularAnchors();
      },
      child: PagedGridView(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 9.w,
          crossAxisSpacing: 9.w,
          childAspectRatio: 106 / 164,
        ),
        builderDelegate: PagedChildBuilderDelegate<AnchorHotRankModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildItemView(value),
        ),
      ),
    );
  }

  _buildItemView(AnchorHotRankModel item) {
    return AppBgView(
      width: 106.w,
      height: 164.w,
      radius: 8.w,
      backgroundColor: AppColor.color_eafafb,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            src: item.logo ?? "",
            width: 78.w,
            height: 78.w,
            borderRadius: BorderRadius.circular(39.w),
            defaultPlace: AppImagePath.app_default_avatar,
          ),
          4.verticalSpace,
          TextView(
            text: item.nickName ?? '',
            color: AppColor.color_333333,
            fontSize: 14.w,
          ),
          6.verticalSpace,
          ImageView(
            src: AppImagePath.mine_anchor_go_home,
            width: 70.w,
            height: 32.w,
          ),
        ],
      ),
      onTap: () => Get.toUserMainHome(item.userId ?? 0),
    );
  }
}
