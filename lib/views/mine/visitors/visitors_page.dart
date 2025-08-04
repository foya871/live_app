import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';
import 'package:live_app/views/recommend/host_item_cell.dart';

import 'visitors_page_controller.dart';

class VisitorsPage extends GetView<VisitorsPageController> {
  const VisitorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('谁看过我')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
        controller: controller.refreshController,
        refreshOnStart: true,
        onRefresh: () async {
          controller.getVisitors(isRefresh: true);
        },
        onLoad: () async {
          controller.getVisitors(isRefresh: false);
        },
        child: PagedMasonryGridView(
          pagingController: controller.pagingController,
          gridDelegateBuilder: (childCount) =>
              const SliverSimpleGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          builderDelegate: PagedChildBuilderDelegate<AnchorInfoModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) => HostItemCell(
              item: value,
              isShowPrice: true,
            ),
          ),
        ));
  }
}
