import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/widget_utils.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/planet/daily_recommend_model.dart';
import '../../../routes/routes.dart';
import 'daily_recommend_logic.dart';
import 'daily_recommend_state.dart';

class DailyRecommendPage extends StatefulWidget {
  const DailyRecommendPage({Key? key}) : super(key: key);

  @override
  State<DailyRecommendPage> createState() => _DailyRecommendPageState();
}

class _DailyRecommendPageState extends State<DailyRecommendPage> {
  final DailyRecommendLogic logic = Get.put(DailyRecommendLogic());
  final DailyRecommendState state = Get.find<DailyRecommendLogic>().state;

  @override
  void dispose() {
    Get.delete<DailyRecommendLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildAppBar("每日推荐"),
      body: EasyRefresh(
        refreshOnStart: true,
        onRefresh: () => logic.loadData(true),
        onLoad: () => logic.loadData(false),
        child: PagedListView<int, DailyRecommendModel>(
          pagingController: logic.pageController,
          builderDelegate: PagedChildBuilderDelegate<DailyRecommendModel>(
            newPageProgressIndicatorBuilder: (context) => Container(),
            firstPageProgressIndicatorBuilder: (context) => Container(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return buildMonthlyRecommend(item);
            },
          ),
        ),
      ),
    );
  }

  Widget buildMonthlyRecommend(DailyRecommendModel item) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 10.h),
          Center(
            child: Text(
              "——${item.monthStr ?? ''}月——",
              style: TextStyle(fontSize: 22.w, color: AppColor.color_474747),
            ),
          ),
          SizedBox(height: 12.h),
          Wrap(
            runSpacing: 12.w,
            spacing: 12.w,
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            children: item.dynamicList?.map((child) {
                  return buildDailyRecommendItem(child, () {
                    if (notEmpty(child.dynamicId)) {
                      Get.todayRecommend(child.dynamicId ?? 0);
                    }
                  });
                }).toList() ??
                [],
          ),
        ],
      ),
    );
  }

  Widget buildDailyRecommendItem(DynamicList child, Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            src: isEmpty(child.coverImg) ? "" : child.coverImg!.first,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r), topRight: Radius.circular(8.r)),
            width: 162.w,
            height: 106.h,
            fit: BoxFit.cover,
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColor.color_eafafb,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8.r),
                  bottomRight: Radius.circular(8.r)),
            ),
            width: 162.w,
            height: 32.h,
            alignment: Alignment.center,
            child: Text(
              Utils.dateFmt(child.checkAt ?? ''),
              style: TextStyle(fontSize: 12.w, color: AppColor.color_27d4d0),
            ),
          ),
        ],
      ),
    );
  }
}
