import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/utils/widget_utils.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../model/mine/invite_profit_model.dart';
import '../../../../model/mine/spread_user_model.dart';
import '../../../../utils/utils.dart';
import 'share_record_logic.dart';
import 'share_record_state.dart';

class ShareRecordPage extends StatefulWidget {
  const ShareRecordPage({Key? key}) : super(key: key);

  @override
  State<ShareRecordPage> createState() => _ShareRecordPageState();
}

class _ShareRecordPageState extends State<ShareRecordPage> {
  final ShareRecordLogic logic = Get.put(ShareRecordLogic());
  final ShareRecordState state = Get.find<ShareRecordLogic>().state;

  @override
  void dispose() {
    Get.delete<ShareRecordLogic>();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildAppBar("推广记录"),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColor.color_eafafb,
              borderRadius: BorderRadius.circular(12.r),
            ),
            margin: EdgeInsets.symmetric(horizontal: 12.w),
            height: 128.h,
            child: Row(
              children: [
                Expanded(
                  flex:4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(() {
                        return Text.rich(TextSpan(
                            children: [
                              TextSpan(text: "${state.totalInvite}",style: TextStyle(fontSize: 26.sp,color: AppColor.color_262626)),
                              TextSpan(text: "人",style: TextStyle(fontSize: 14.sp,color: AppColor.color_40132D)),
                            ]
                        ));
                      }),
                      Text("累计邀请",style: TextStyle(fontSize: 12.sp,color: AppColor.color_b9b9b9),),
                    ],
                  ),
                ),
                Container(height: 80.h,width: 1.w,color: AppColor.color_24d4d0,),
                Expanded(
                  flex:5,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(() {
                        return Text.rich(TextSpan(
                            children: [
                              TextSpan(text: "${state.totalProfit}",style: TextStyle(fontSize: 26.sp,color: AppColor.color_262626)),
                              TextSpan(text: "元",style: TextStyle(fontSize: 14.sp,color: AppColor.color_40132D)),
                            ]
                        ));
                      }),
                      Text("累计邀请",style: TextStyle(fontSize: 12.sp,color: AppColor.color_b9b9b9),),
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 10.h,),
          TabBar(
            tabs: state.tabs.map((item)=> Text(item)).toList(),
            indicatorColor: AppColor.color_24d4d0,
            labelColor: AppColor.color_24d4d0,
            unselectedLabelColor: AppColor.color_666666,
            labelStyle: TextStyle(fontSize: 14.sp),
            unselectedLabelStyle: TextStyle(fontSize: 14.sp),
            labelPadding: EdgeInsets.symmetric(vertical: 12.h),
            controller: logic.tabController,
          ),
          Expanded(
            child: TabBarView(
              controller: logic.tabController,
              children: [
                buildTodayInviteList(),
                buildTodayProfitList(),
                buildHistoryInviteList(),
              ],
            )
          ),
        ],
      ),
    );
  }

  Widget buildRecordItem(SpreadUserModel item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 15.h,),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text("${item.nickName ?? ''} 通过您的链接注册并登录",style: TextStyle(fontSize: 14.sp,color: AppColor.color_333333),),
        ),
        SizedBox(height: 7.h,),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(Utils.dateFmt(item.createdAt ?? ''),style: TextStyle(fontSize: 12.sp,color: AppColor.color_B0B0B0),),
        ),
        SizedBox(height: 15.h,),
        Container(
          color: AppColor.color_F0F0F0,
          height: 1.h,
          margin: EdgeInsets.symmetric(horizontal: 12.w),
        ),
      ],
    );
  }


  Widget buildProfitItem(UserTrans item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 15.h,),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text("${item.nikeName ?? ''} 充值${item.amount}元，您获得${item.giveGold}元返利",style: TextStyle(fontSize: 14.sp,color: AppColor.color_333333),),
        ),
        SizedBox(height: 7.h,),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(Utils.dateFmt(item.createdAt ?? ''),style: TextStyle(fontSize: 12.sp,color: AppColor.color_B0B0B0),),
        ),
        SizedBox(height: 15.h,),
        Container(
          color: AppColor.color_F0F0F0,
          height: 1.h,
          margin: EdgeInsets.symmetric(horizontal: 12.w),
        ),
      ],
    );
  }

  Widget buildTodayInviteList() {
    return EasyRefresh(
      refreshOnStart: true,
      onRefresh: ()=> logic.loadTodayData(true),
      onLoad: ()=> logic.loadTodayData(false),
      child: PagedListView<int,SpreadUserModel>(
        pagingController: logic.tiPageController,
        builderDelegate: PagedChildBuilderDelegate<SpreadUserModel>(
          newPageProgressIndicatorBuilder: (context) => Container(),
          firstPageProgressIndicatorBuilder: (context) => Container(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return buildRecordItem(item);
          },
        ),
      ),
    );
  }

  Widget buildTodayProfitList() {
    return EasyRefresh(
      refreshOnStart: true,
      onRefresh: ()=> logic.loadProfitData(true),
      onLoad: ()=> logic.loadProfitData(false),
      child: PagedListView<int,UserTrans>(
        pagingController: logic.tpPageController,
        builderDelegate: PagedChildBuilderDelegate<UserTrans>(
          newPageProgressIndicatorBuilder: (context) => Container(),
          firstPageProgressIndicatorBuilder: (context) => Container(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return buildProfitItem(item);
          },
        ),
      ),
    );
  }

  Widget buildHistoryInviteList() {
    return EasyRefresh(
      refreshOnStart: true,
      onRefresh: ()=> logic.loadHistoryData(true),
      onLoad: ()=> logic.loadHistoryData(false),
      child: PagedListView<int,SpreadUserModel>(
        pagingController: logic.hiPageController,
        builderDelegate: PagedChildBuilderDelegate<SpreadUserModel>(
          newPageProgressIndicatorBuilder: (context) => Container(),
          firstPageProgressIndicatorBuilder: (context) => Container(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return buildRecordItem(item);
          },
        ),
      ),
    );
  }

}