import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/base_refresh/base_refresh_widget.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/planet/daily_recommend_model.dart';
import 'package:live_app/model/planet/dynamic_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/views/planet/widget/post_cell.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_dynamics_controller.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_daily_rc_controller.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_listeners_controllder.dart';
import 'package:live_app/views/mine/my_like/controllers/my_like_date_girl_controller.dart';

import '../../../model/community/community_model.dart';
import '../../../model/planet/dynamic_source_model.dart';
import '../../../model/video_base_model.dart';
import '../../community/list/community_cell.dart';
import '../../planet/widget/anonymous_treehole_cell.dart';
import '../../planet/widget/dynamic_cell.dart';
import '../../planet/widget/recommend_community_cell.dart';
import '../../planet/widget/recommend_video_cell.dart';
import '../../planet/widget/treehole_cell.dart';
import '../buy_record/widget/video_cell.dart';
import 'controllers/my_like_video_controller.dart';

class MyLikeListPage extends StatelessWidget {
  final String title;

  const MyLikeListPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    if (title == "每日推荐") {
      final controller = Get.find<MyLikeDailyRcController>();
      return BaseRefreshWidget(
        controller,
        child: PagedListView<int, DynamicSourceModel>(
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicSourceModel>(
              newPageProgressIndicatorBuilder: (context) => Container(),
              firstPageProgressIndicatorBuilder: (context) => Container(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                switch (item.classifyType) {
                  case 7:
                    return RecommendCommunityCell(
                            item, () => controller.sourceLike(item))
                        .onOpaqueTap(() {
                      if (item.classifyType == 4) {
                        Get.todayRecommend(item.dynamicId ?? 0);
                      } else if (item.classifyType == 9) {
                        Get.toVideoDetail(item.dynamicId ?? 0);
                      } else if (item.classifyType == 7) {
                        Get.toGameDetail(item.dynamicId ?? 0);
                      } else {
                        Get.toPostDetail(
                            item.dynamicId ?? 0,
                            controller.pagingControllers.itemList!
                                .map((e) => e.dynamicId ?? 0)
                                .toList());
                      }
                    });
                  case 9:
                    return RecommendVideoCell(
                        item, () => controller.sourceLike(item));
                  default:
                    return RecommendCommunityCell(
                            item, () => controller.sourceLike(item))
                        .onOpaqueTap(() {
                      if (item.classifyType == 4) {
                        Get.todayRecommend(item.dynamicId ?? 0);
                      } else if (item.classifyType == 9) {
                        Get.toVideoDetail(item.dynamicId ?? 0);
                      } else if (item.classifyType == 7) {
                        Get.toGameDetail(item.dynamicId ?? 0);
                      } else {
                        Get.toPostDetail(
                            item.dynamicId ?? 0,
                            controller.pagingControllers.itemList!
                                .map((e) => e.dynamicId ?? 0)
                                .toList());
                      }
                    });
                }
              }),
        ),
      );
    }
    if (title == "视频") {
      final controller = Get.find<MyLikeVideoController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, VideoBaseModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
            firstPageProgressIndicatorBuilder: (context) =>
            const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
            const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => VideoCell(
              model: item,
            ),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 1,
              childAspectRatio: 130 / 54),
        ),
      );
    }
    if (title == "动态") {
      final controller = Get.find<MyLikeDynamicsController>();
      return BaseRefreshWidget(
        controller,
        child: PagedListView<int, DynamicModel>.separated(
          pagingController: controller.pagingControllers,
          // padding: EdgeInsets.symmetric(horizontal: 12.w),
          addAutomaticKeepAlives: true,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) => DynamicCell(value),
          ),
          separatorBuilder: (context, index) => 10.verticalSpace,
        ),
      );
    }
    if (title == "树洞") {
      final controller = Get.find<MyLikeListenersControllder>();
      return BaseRefreshWidget(
        controller,
        child: PagedListView<int, DynamicModel>.separated(
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
            newPageProgressIndicatorBuilder: (context) => Container(),
            firstPageProgressIndicatorBuilder: (context) => Container(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return AnonymousTreeholeCell(
                item,
                whiteSkin: true,
              ).onOpaqueTap(() {
                Get.toPostDetail(
                    item.dynamicId ?? 0,
                    controller.pagingControllers.itemList!
                        .map((e) => e.dynamicId ?? 0)
                        .toList());
              });
            },
          ),
          separatorBuilder: (context, index) => SizedBox(height: 10.w),
        ),
      );
    }
    if (title == "把妹三千") {
      final controller = Get.find<MyLikeDateGirlController>();
      return BaseRefreshWidget(
        controller,
        child: PagedListView<int, DynamicModel>.separated(
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
            newPageProgressIndicatorBuilder: (context) => Container(),
            firstPageProgressIndicatorBuilder: (context) => Container(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return PostCell(item).onOpaqueTap(() {
                Get.toPostDetail(
                  item.dynamicId ?? 0,
                  controller.pagingControllers.itemList!
                      .map((e) => e.dynamicId ?? 0)
                      .toList(),
                );
              });
            },
          ),
          separatorBuilder: (context, index) => Divider(
            height: 1.h,
            color: AppColor.color_EFEFEF,
            indent: 12.w,
            endIndent: 12.w,
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
