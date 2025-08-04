import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/base_refresh/base_refresh_widget.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/planet/dynamic_model.dart';
import 'package:live_app/model/video_base_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/mine/buy_record/widget/comic_cell.dart';
import 'package:live_app/views/mine/buy_record/widget/fans_group_cell.dart';
import 'package:live_app/views/mine/buy_record/widget/game_cell.dart';
import 'package:live_app/views/mine/buy_record/widget/novel_cell.dart';
import 'package:live_app/views/mine/buy_record/widget/portray_cell.dart';
import 'package:live_app/views/planet/widget/post_cell.dart';
import 'package:live_app/views/mine/buy_record/widget/video_cell.dart';

import '../../../components/image_view.dart';
import '../../../model/mine/fans_group_model.dart';
import '../../../utils/utils.dart';
import 'buy_record_logic.dart';

class BuyMineRecordPage extends StatelessWidget {
  final title;
  BuyMineRecordPage({super.key, required this.title});
  final BuyRecordLogic logic = Get.put(BuyRecordLogic());

  @override
  Widget build(BuildContext context) {
    if (title == "粉丝团") {
      return BaseRefreshWidget(
        logic.fstController,
        child: PagedGridView<int, FansGroupModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: logic.fstController.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<FansGroupModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) =>
                  FansGroupCell(model: item)),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 8.w,
              crossAxisCount: 1,
              childAspectRatio: 173 / 30),
        ),
      );
    }
    if (title == "视频") {
      return BaseRefreshWidget(
        logic.spController,
        child: PagedGridView<int, VideoBaseModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: logic.spController.pagingControllers,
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
    if (title == "写真") {
      return BaseRefreshWidget(
        logic.xzController,
        child: PagedGridView<int, DynamicModel>(
          padding: EdgeInsets.only(top: 10, left: 4.w, right: 4.w),
          addAutomaticKeepAlives: true,
          pagingController: logic.xzController.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return PortrayCell(item: item).onOpaqueTap(() {
                  Get.toPostDetail(
                    item.dynamicId ?? 0,
                    logic.xzController.pagingControllers.itemList!
                        .map((e) => e.dynamicId ?? 0)
                        .toList(),
                  );
                });
              }),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 140 / 220),
        ),
      );
    }
    if (title == "动态") {
      return BaseRefreshWidget(
        logic.bmsqController,
        child: PagedListView<int, DynamicModel>.separated(
          pagingController: logic.bmsqController.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
            newPageProgressIndicatorBuilder: (context) => Container(),
            firstPageProgressIndicatorBuilder: (context) => Container(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return PostCell(item).onOpaqueTap(() {
                Get.toPostDetail(
                  item.dynamicId ?? 0,
                  logic.bmsqController.pagingControllers.itemList!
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
    if (title == "漫画") {
      return BaseRefreshWidget(
        logic.mhController,
        child: PagedGridView<int, DynamicModel>(
          padding: EdgeInsets.only(top: 10, left: 4.w, right: 4.w),
          addAutomaticKeepAlives: true,
          pagingController: logic.mhController.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return ComicCell(item: item).onOpaqueTap(() {
                  Get.toPostDetail(
                      item.dynamicId ?? 0,
                      logic.mhController.pagingControllers.itemList!
                          .map((e) => e.dynamicId ?? 0)
                          .toList());
                });
              }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 140 / 220),
        ),
      );
    }

    if (title == "小说") {
      return BaseRefreshWidget(
        logic.xsController,
        child: PagedGridView<int, DynamicModel>(
          padding: EdgeInsets.only(top: 10, left: 4.w, right: 4.w),
          addAutomaticKeepAlives: true,
          pagingController: logic.xsController.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return NovelCell(
                  item: item,
                ).onOpaqueTap(() {
                  Get.toPostDetail(
                    item.dynamicId ?? 0,
                    logic.xsController.pagingControllers.itemList!
                        .map((e) => e.dynamicId ?? 0)
                        .toList(),
                  );
                });
              }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 3,
              childAspectRatio: 140 / 220),
        ),
      );
    }
    if (title == "游戏") {
      return BaseRefreshWidget(
        logic.yxController,
        child: PagedGridView<int, DynamicModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: logic.yxController.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return GameCell(
                  item: item,
                ).onOpaqueTap(() {
                  Get.toPostDetail(
                      item.dynamicId ?? 0,
                      logic.yxController.pagingControllers.itemList!
                          .map((e) => e.dynamicId ?? 0)
                          .toList());
                });
              }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 8.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 162 / 140),
        ),
      );
    }
    return Container();
  }
}
