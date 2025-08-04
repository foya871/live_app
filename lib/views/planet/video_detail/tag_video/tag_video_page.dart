import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/ad_banner/ad_banner.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/model/video_base_model.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/views/mine/buy_record/widget/video_cell.dart';

import 'tag_video_page_controller.dart';

///根据标签搜索视频
class TagVideoPage extends GetView<TagVideoPageController> {
  const TagVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.tag.value)),
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () {
        controller.getHttpData(isRefresh: true);
      },
      onLoad: () {
        controller.getHttpData(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingControllers,
        padding: EdgeInsets.symmetric(vertical: 20.w),
        builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => VideoCell(model: value),
        ),
        separatorBuilder: (context, index) =>
            (index + 1) % controller.interval == 0
                ? AdBanner(adress: AdPlaceNameEnum.PLAY_PAGE, height: 93.w)
                    .marginSymmetric(horizontal: 12.w)
                : const SizedBox.shrink(),
      ),
    );
  }
}
