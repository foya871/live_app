import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/mine/my_home/treehole_view.dart';
import 'package:live_app/views/mine/my_home/video_view.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/utils.dart';
import '../../../utils/widget_utils.dart';
import '../../planet/user_home/dynamic_view.dart';
import '../../planet/user_home/fans_club_view.dart';
import 'my_home_logic.dart';
import 'my_home_state.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final MyHomeLogic logic = Get.put(MyHomeLogic());
  final MyHomeState state = Get.find<MyHomeLogic>().state;

  @override
  void dispose() {
    Get.delete<MyHomeLogic>();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildAppBar("", white: false, backgroundColor: AppColor.transparent,),
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Expanded(
            child: EasyRefresh(
              onRefresh: (){
                if(state.tabIndex.value == 2){
                  logic.getVideoPersonList(true);
                }else {
                  logic.getDynamicPersonList(true);
                }
              },
              onLoad: () {
                if(state.tabIndex.value == 2){
                  logic.getVideoPersonList(false);
                }else {
                  logic.getDynamicPersonList(false);
                }
              },
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        ImageView(
                          src: AppImagePath.planet_bg_user_home,
                          fit: BoxFit.cover,
                          width: 1.sw,
                          height: 351.h,
                        ),
                        Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.white.withValues(alpha: 0.5),
                                    borderRadius: BorderRadius.circular(15.r),
                                  ),
                                  margin: EdgeInsets.only(top: 174.h),
                                  width: 336.w,
                                  height: 94.h,
                                ),
                                Positioned(
                                  left: 32.w,
                                  right: 32.w,
                                  top: 160.h,
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            children: [
                                              SizedBox(height: 70.h,),
                                              Obx(() {
                                                return ImageView(
                                                  src: state.user.value.logo ?? '',
                                                  width: 60.w,
                                                  height: 60.w,
                                                  borderRadius: BorderRadius.circular(30.r),
                                                );
                                              }),
                                              Container(
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: AppColor.white
                                                          .withValues(alpha: 0.5),
                                                      width: 2.r),
                                                  shape: BoxShape.circle,
                                                ),
                                                width: 60.w,
                                                height: 60.w,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Flexible(
                                                      child: Obx(() {
                                                        return WidgetUtils.buildTextField(null, null, 14.sp, AppColor.color_333333, "请输入用户名",
                                                          focusNode: state.focusNode,
                                                          autofocus: true,
                                                          defText: state.user.value.nickName ?? '',padding: EdgeInsets.zero,enabled: state.editNickName.value,
                                                        textInputAction: TextInputAction.done,onSubmitted: (v)=> logic.editNickName(v));
                                                      }),
                                                    ),
                                                    Padding(padding: EdgeInsets.all(4.w), child: Image.asset(AppImagePath.mine_ic_nickname_edit,width: 15.w,))
                                                    .onTap((){
                                                      state.editNickName.value = !state.editNickName.value;
                                                      state.focusNode.canRequestFocus = true;
                                                      if (state.editNickName.value) {
                                                        // FocusScope.of(context).requestFocus(state.focusNode);
                                                        state.focusNode.requestFocus();
                                                      } else {
                                                        state.focusNode.unfocus();
                                                      }
                                                    }),
                                                  ],
                                                ),
                                                Text("UID:${state.userId}",style: TextStyle(fontSize: 10.sp,color: AppColor.color_6A6A6A),),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Obx(() {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          spacing: 20.w,
                                          children: [
                                            buildDetailItem("${state.user.value.ua ?? 0}","关注"),
                                            buildDetailItem("${state.user.value.friends ?? 0}","好友"),
                                            buildDetailItem("${state.user.value.bu ?? 0}","粉丝"),
                                            buildDetailItem("${state.user.value.fansGroupNum ?? 0}","粉丝团"),
                                          ],
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 32.h,
                            ),
                            Container(
                              width: 1.sw,
                              height: 43.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(15.r),
                                  topRight: Radius.circular(15.r),
                                ),
                                color: AppColor.white,
                              ),
                              child: Obx(() {
                                if(isEmpty(state.tabs.value) || state.tabController == null) return Container();
                                return TabBar(
                                  labelStyle: TextStyle(
                                      fontSize: 14.w,
                                      color: AppColor.color_27d4d0,
                                      fontWeight: FontWeight.w500),
                                  unselectedLabelStyle: TextStyle(
                                      fontSize: 14.w,
                                      color: AppColor.color_666666,
                                      fontWeight: FontWeight.w500),
                                  tabs: state.tabs.map((tab) => Text(tab)).toList(),
                                  labelPadding: EdgeInsets.symmetric(
                                      horizontal: 10.w, vertical: 10.h),
                                  controller: state.tabController,
                                  indicatorColor: AppColor.color_27d4d0,
                                  dividerColor: AppColor.color_F0F0F0,
                                );
                              }),
                            ),
                          ],
                        )
                      ],
                    ),
                    Obx(() {
                      return IndexedStack(
                        index: state.tabIndex.value,
                        children: [
                          DynamicView(),
                          TreeholeView(),
                          VideoView(),
                          if(state.user.value.hasFansGroup == true)
                            FansClubView(),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget buildTagItem(String e) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
      child: Text(
        e,
        style: TextStyle(fontSize: 10.sp, color: AppColor.color_333333),
      ),
    );
  }

  Widget buildDetailItem(String num, String title) {
    return Text.rich(TextSpan(
      children: [
        TextSpan(text: num,style: TextStyle(fontSize: 16.sp, color: AppColor.black)),
        TextSpan(text: title,style: TextStyle(fontSize: 10.sp, color: AppColor.color_6A6A6A)),
      ]
    ));
  }

}