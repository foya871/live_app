import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/widget_utils.dart';
import 'package:live_app/views/planet/widget/post_cell.dart';

import '../../../assets/app_color.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/planet/dynamic_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/utils.dart';
import 'post_list_logic.dart';
import 'post_list_state.dart';

class PostListPage extends StatefulWidget {
  const PostListPage({Key? key}) : super(key: key);

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {
  final PostListLogic logic = Get.put(PostListLogic());
  final PostListState state = Get.find<PostListLogic>().state;

  @override
  void dispose() {
    Get.delete<PostListLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildAppBar("把妹三千"),
      body: EasyRefresh(
        refreshOnStart: true,
        onRefresh: () => logic.loadData(true),
        onLoad: () => logic.loadData(false),
        child: PagedListView<int, DynamicModel>.separated(
          pagingController: logic.pageController,
          builderDelegate: PagedChildBuilderDelegate<DynamicModel>(
            newPageProgressIndicatorBuilder: (context) => Container(),
            firstPageProgressIndicatorBuilder: (context) => Container(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return PostCell(item).onOpaqueTap(() {
                Get.toPostDetail(
                  item.dynamicId ?? 0,
                  logic.pageController.itemList!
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
      ),
    );
  }
}
