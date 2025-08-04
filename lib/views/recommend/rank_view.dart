import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/anchor/anchor_hot_rank_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/recommend/rank_view_controller.dart';

import '../../components/base_page/base_loading_widget.dart';
import '../../components/no_more/no_data.dart';
import '../../components/no_more/no_more.dart';

class RankView extends GetView<RankViewController> {
  const RankView({super.key});

  Widget _buildHeader() {
    final itemW = (Get.width - 50.w) / 3.0;
    return Container(
      height: 30.w,
      decoration: BoxDecoration(
          color: const Color(0xffeeeeee),
          borderRadius: BorderRadius.circular(15.w)),
      child: Row(
        children: controller.types.mapIndexed((i, e) {
          final selected = i == controller.index.value;
          final textColor = selected ? Colors.white : Color(0xff27d4d0);
          return Container(
            width: itemW,
            height: 30.w,
            alignment: Alignment.center,
            decoration: selected
                ? const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                            AppImagePath.recommend_rank_selected_bg)))
                : null,
            child: TextView(
              text: e,
              color: textColor,
              fontSize: 14.w,
              fontWeight: FontWeight.bold,
            ),
          ).onOpaqueTap(() => controller.changeType(i));
        }).toList(),
      ),
    ).marginHorizontal(25.w);
  }

  Widget _buildSingleRank(AnchorHotRankModel model, int index) {
    final textColor = index == 2
        ? const Color(0xffff9683)
        : index == 1
            ? const Color(0xffff7171)
            : const Color(0xffcaaf5d);
    final bgImg = index == 1
        ? AppImagePath.recommend_r1_bg
        : index == 3
            ? AppImagePath.recommend_r3_bg
            : AppImagePath.recommend_r2_bg;
    final iconImg = index == 1
        ? AppImagePath.recommend_r1
        : index == 3
            ? AppImagePath.recommend_r3
            : AppImagePath.recommend_r2;

    return SizedBox(
      width: 94.w,
      height: 153.w,
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Container(
            width: 94.w,
            height: 138.w,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(bgImg), repeat: ImageRepeat.noRepeat)),
            child: Column(
              children: [
                TextView(
                  text: model.nickName ?? '',
                  color: textColor,
                  fontSize: 15.w,
                  fontWeight: FontWeight.bold,
                  maxLines: 1,
                ).marginTop(49.w),
                12.verticalSpaceFromWidth,
                TextView(
                  text: '消费金额',
                  color: textColor,
                  fontSize: 15.w,
                ),
                3.verticalSpaceFromWidth,
                TextView(
                  text: '${model.giftNum ?? 0}',
                  color: textColor,
                  fontSize: 15.w,
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 22.w,
            child: ImageView(
              src: model.logo ?? '',
              width: 50.w,
              height: 50.w,
              borderRadius: BorderRadius.circular(25.w),
            ),
          ),
          Positioned(
            top: 39.w,
            left: 37.w,
            child: Image.asset(
              iconImg,
              width: 20.w,
              height: 22.w,
            ),
          )
        ],
      ),
    ).onTap(() => Get.toUserMainHome(model.userId ?? 0));
  }

  Widget _buildHeaderBox() {
    final items = controller.pageController.itemList ?? [];
    if (items.isEmpty) return const SizedBox.shrink();
    final length = items.length;
    var list = [];
    if (length < 3) {
      list = items.sublist(0, length);
    } else {
      list = items.sublist(0, 3);
    }

    return Center(
      child: SizedBox(
        width: 326.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (list.length >= 2) _buildSingleRank(list[1], 2).marginTop(20.w),
            _buildSingleRank(list[0], 1),
            if (list.length == 3) _buildSingleRank(list[2], 3).marginTop(20.w),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(AnchorHotRankModel model) {
    final index = (controller.pageController.itemList ?? []).indexOf(model) + 1;
    return SizedBox(
      height: 40.w,
      child: Row(
        children: [
          TextView(
            text: '$index',
            color: const Color(0xffb0b0b0),
          ),
          12.horizontalSpace,
          ImageView(
            src: model.logo ?? '',
            width: 40.w,
            height: 40.w,
            borderRadius: BorderRadius.circular(20.w),
          ),
          5.horizontalSpace,
          TextView(
            text: model.nickName ?? '',
            fontSize: 13.w,
            fontWeight: FontWeight.bold,
          ),
          Expanded(
              child: TextView(
            text: "消费金额:${model.giftNum ?? 0}",
            color: Color(0xffff8b6e),
            textAlign: TextAlign.right,
          ))
        ],
      ),
    ).onTap(() => Get.toUserMainHome(model.userId ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
      (_) => NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            _buildHeader().sliver,
            10.verticalSpaceFromWidth.sliver,
            SizedBox(
              child: TextView(
                text: "每周一中午刷新",
                color: const Color(0xff27d4d0),
                fontSize: 14.w,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
            ).sliver,
            10.verticalSpaceFromWidth.sliver,
            _buildHeaderBox().sliver,
          ];
        },
        body: (controller.pageController.itemList ?? []).length <= 3
            ? const NoData()
            : Container(
                decoration: BoxDecoration(
                    color: const Color(0xffeeeeee),
                    borderRadius: BorderRadius.circular(12.w)),
                padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 14.w),
                child: ListView.separated(
                    itemBuilder: (context, index) {
                      final item =
                          controller.pageController.itemList!.sublist(3)[index];
                      return _buildItem(item);
                    },
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 15.w),
                    itemCount:
                        controller.pageController.itemList!.sublist(3).length),
//  RefreshIndicator(
//                   onRefresh: () =>
//                       Future.sync(() => controller.pageController.refresh()),
//                   child: PagedListView<int, AnchorHotRankModel>.separated(
//                     padding: EdgeInsets.symmetric(horizontal: 14.w),
//                     addAutomaticKeepAlives: true,
//                     pagingController: controller.pageController,
//                     separatorBuilder: (context, index) =>
//                         SizedBox(height: 20.w),
//                     builderDelegate: PagedChildBuilderDelegate(
//                       itemBuilder: (context, item, index) {
//                         final item = controller.pageController.itemList
//                             ?.sublist(3)[index];
//                         if (item == null) return const SizedBox.shrink();
//                         return _buildItem(item);
//                       },
//                       noMoreItemsIndicatorBuilder: (_) => const NoMore(),
//                       noItemsFoundIndicatorBuilder: (_) => const NoData(),
//                       firstPageProgressIndicatorBuilder: (context) =>
//                           const BaseLoadingWidget(),
//                     ),
//                   ),
//                 ),
              ).baseMarginHorizontal,
      ),
      onLoading: const BaseLoadingWidget(),
    );
  }
}
