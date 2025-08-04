import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/base_page/base_loading_widget.dart';
import 'package:live_app/components/easy_button.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';
import 'package:live_app/model/anchor/sex_type_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/recommend/rc_view_controller.dart';
import '../../model/anchor/anchor_hot_rank_model.dart';
import 'host_item_cell.dart';

class RcView extends GetView<RcViewController> {
  const RcView({super.key});

  Widget _buildBox() {
    final rcItems = controller.types.where((e) => e.recommend == true).toList();
    if (rcItems.isEmpty) return const SizedBox.shrink();
    final gap = 10.w;
    final itemH = (170.w - gap) / 2.0;
    return SizedBox(
      height: 170.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Stack(
              children: [
                ImageView(
                    src: rcItems.first.coverImg ?? '',
                    width: double.infinity,
                    height: 170.w,
                    borderRadius: BorderRadius.circular(10.w)),
              ],
            ).onTap(() => Get.toRcType(rcItems, 0)),
          ),
          10.horizontalSpace,
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (rcItems.length >= 2)
                  SizedBox(
                    width: double.infinity,
                    height: itemH,
                    child: Stack(
                      children: [
                        ImageView(
                            src: rcItems[1].coverImg ?? '',
                            width: double.infinity,
                            height: itemH,
                            borderRadius: BorderRadius.circular(10.w)),
                      ],
                    ),
                  ).onTap(() => Get.toRcType(rcItems, 1)),
                if (rcItems.length >= 3)
                  SizedBox(
                    width: double.infinity,
                    height: itemH,
                    child: Stack(
                      children: [
                        ImageView(
                            src: rcItems[2].coverImg ?? '',
                            width: double.infinity,
                            height: itemH,
                            borderRadius: BorderRadius.circular(10.w)),
                      ],
                    ),
                  ).onTap(() => Get.toRcType(rcItems, 2))
              ],
            ),
          )
        ],
      ),
    ).baseMarginHorizontal;
  }

  Widget _buildBtn(Map<String, dynamic> map) {
    final title = map["title"];
    final index = map['index'];
    final selected = index == controller.selectedIndex.value;
    final bgColor =
        selected ? const Color(0xff24d4d0) : const Color(0xffededed);
    final textColor = selected ? Colors.white : const Color(0xff909090);
    return EasyButton(
      title,
      height: 28.w,
      borderRadius: BorderRadius.circular(14.w),
      backgroundColor: bgColor,
      textStyle: kTextStyle(textColor, fontsize: 14.w, weight: FontWeight.w400),
      onTap: () => controller.selectBtn(index),
    );
  }

  ///全部和在线
  Widget _buildTypes() {
    // if (controller.types.isEmpty) return const SizedBox.shrink();
    return SizedBox(
        height: 28.w,
        child: ListView.separated(
          itemCount: controller.filterBtns.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) =>
              _buildBtn(controller.filterBtns[index]),
          separatorBuilder: (context, index) => SizedBox(width: 10.w),
        )).baseMarginL;
  }

  Widget _buildListView() {
    final itemW = (Get.width - 14.w * 2 - 10.w) / 2.0;
    final itemH = 246.w;
    final asp = itemW / itemH;
    return RefreshIndicator(
      onRefresh: () => Future.sync(() => controller.pageController.refresh()),
      child: PagedGridView<int, AnchorInfoModel>(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        addAutomaticKeepAlives: true,
        pagingController: controller.pageController,
        builderDelegate: PagedChildBuilderDelegate(
          itemBuilder: (context, item, index) => HostItemCell(item: item),
          noMoreItemsIndicatorBuilder: (_) => const NoMore(),
          noItemsFoundIndicatorBuilder: (_) => const NoData(),
          firstPageProgressIndicatorBuilder: (context) =>
              const BaseLoadingWidget(),
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 10.w,
            childAspectRatio: asp),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        _buildBox(),
        15.verticalSpaceFromWidth,
        _buildTypes(),
        10.verticalSpaceFromWidth,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
        (_) => NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                return [_buildHeader().sliver];
              },
              body: _buildListView(),
            ),
        onLoading: const BaseLoadingWidget());
  }
}
