import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/model/ai/ai_models.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';

import '../../../../../assets/app_color.dart';
import '../../../../../components/ad_banner/ad_card_banner.dart';
import '../../../../../components/app_bg_view.dart';
import '../../../../../components/no_more/no_data.dart';
import '../../../../../components/no_more/no_more.dart';
import '../../common/stencil_item_view.dart';
import 'picture_change_face_page_controller.dart';

class PictureChangeFacePage extends GetView<PictureChangeFacePageController> {
  const PictureChangeFacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRefresh.builder(
      controller: controller.refreshController,
      onRefresh: () async => controller.fetchStencil(
          isRefresh: true, index: controller.tabIndex.value),
      onLoad: () async => controller.fetchStencil(
          isRefresh: false, index: controller.tabIndex.value),
      childBuilder: (BuildContext context, ScrollPhysics physics) {
        return NestedScrollView(
          physics: physics,
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              _buildHeadView().sliver,
              SliverAppBar(
                automaticallyImplyLeading: false,
                centerTitle: true,
                pinned: true,
                title: _buildTabBars(),
              ),
            ];
          },
          body: TabBarView(
            controller: controller.tabController,
            children: [
              _buildTabBarView(controller.pagingControllerMostUse),
              _buildTabBarView(controller.pagingControllerNewUpload),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeadView() {
    return Column(
      children: [
        15.verticalSpace,
        const AdCardBanner(address: AdPlaceNameEnum.INDEXBANNER),
        12.verticalSpace,

        ///剩余次数
        Obx(() => AppBgView(
              height: 22.w,
              backgroundColor: AppColor.color_E9FEFE,
              text:
                  "当前剩余图片换脸次数:${controller.userService.user.aiImgChangeFaceNum ?? 0}",
              textColor: AppColor.color_27d4d0,
              textSize: 12.w,
            )),
        12.verticalSpace,
      ],
    );
  }

  Widget _buildTabBars() {
    final style = TextStyle(fontSize: 14.w);
    return SizedBox(
      height: 30.w,
      child: Obx(() => TabBar(
            controller: controller.tabController,
            tabs: controller.tabs
                .map((e) => Tab(
                    child: _buildTabItemView(
                        e.item1, controller.tabIndex.value == e.item2)))
                .toList(),
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorSize: TabBarIndicatorSize.tab,
            labelColor: Colors.white,
            labelStyle: style,
            unselectedLabelColor: AppColor.color_24d4d0,
            unselectedLabelStyle: style,
            dividerHeight: 0,
            indicatorColor: AppColor.transparent,
            onTap: (index) =>
                controller.tabIndex.value = controller.tabs[index].item2,
          )),
    );
  }

  Widget _buildTabItemView(String title, bool isSelected) {
    return AppBgView(
      width: 86.w,
      height: 30.w,
      radius: 15.w,
      backgroundColor:
          isSelected ? AppColor.color_27d4d0 : AppColor.color_EEFCFC,
      text: title,
      textColor: isSelected ? AppColor.white : AppColor.color_27d4d0,
      textSize: 14.w,
    );
  }

  Widget _buildTabBarView(
      PagingController<int, AiStencilModel> pagingController) {
    return PagedMasonryGridView(
      pagingController: pagingController,
      gridDelegateBuilder: (childCount) =>
          const SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      addAutomaticKeepAlives: true,
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      physics: const NeverScrollableScrollPhysics(),
      builderDelegate: PagedChildBuilderDelegate<AiStencilModel>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) => index == 1 || index == 2
            ? StencilItemView.small(
                isVideo: false,
                stencilId: value.stencilId,
                title: value.stencilName,
                coverImageUrl: value.originalImg,
                price: value.amount,
                useCount: value.useNum ?? 0,
              )
            : StencilItemView.big(
                isVideo: false,
                stencilId: value.stencilId,
                title: value.stencilName,
                coverImageUrl: value.originalImg,
                price: value.amount,
                useCount: value.useNum ?? 0,
              ),
      ),
    );
  }
}
