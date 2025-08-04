import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/anchor/gift_wall_model.dart';

import '../../../../components/no_more/no_data.dart';
import 'gift_page_controller.dart';

class GiftPage extends GetView<GiftPageController> {
  const GiftPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_F7F7F7,
      appBar: AppBar(
        title: const Text('礼物墙'),
        backgroundColor: Colors.transparent,
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(isRefresh: false);
      },
      child: PagedGridView(
        pagingController: controller.pagingControllers,
        addAutomaticKeepAlives: true,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
        builderDelegate: PagedChildBuilderDelegate<GiftWallModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => _buildItemView(item)),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisSpacing: 6.w,
          mainAxisSpacing: 12.w,
          crossAxisCount: 3,
        ),
      ),
    );
  }

  _buildItemView(GiftWallModel item) {
    return AppBgView(
      width: 108.w,
      height: 122.w,
      radius: 8.w,
      backgroundColor: AppColor.white,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.w),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Center(
            child: ImageView(
              src: item.giftImg ?? "",
              width: 63.w,
              height: 63.w,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ImageView(
                src: item.sendLogo ?? "",
                width: 18.w,
                height: 18.w,
                borderRadius: BorderRadius.circular(9.w),
              ),
              4.horizontalSpace,
              TextView(
                text: item.sendNickName ?? "",
                color: AppColor.color_262626,
                fontSize: 10.w,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
