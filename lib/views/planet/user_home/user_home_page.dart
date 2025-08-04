import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/widget_utils.dart';

import '../../../assets/app_color.dart';
import '../../../routes/routes.dart';
import 'dynamic_view.dart';
import 'fans_club_view.dart';
import 'user_home_logic.dart';
import 'user_home_state.dart';

///用户主页
class UserHomePage extends StatefulWidget {
  const UserHomePage({Key? key}) : super(key: key);

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  final UserHomeLogic logic = Get.put(UserHomeLogic());
  final UserHomeState state = Get.find<UserHomeLogic>().state;

  @override
  void dispose() {
    Get.delete<UserHomeLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildRxAppBar(
        state.nickName,
        white: false,
        backgroundColor: AppColor.transparent,
        actions: [
          GestureDetector(
            onTap: () => Get.toAnchorGiftWall(logic.state.userId),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.black.withValues(alpha: 0.35),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18.r),
                    bottomLeft: Radius.circular(18.r)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.w),
              child: Row(
                children: [
                  Image.asset(
                    AppImagePath.planet_ic_gift_wall,
                    width: 30.w,
                  ),
                  Text(
                    "礼物墙",
                    style: TextStyle(fontSize: 13.w, color: AppColor.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Expanded(
            child: EasyRefresh(
              onRefresh: () => logic.loadData(),
              onLoad: () => logic.getDynamicPersonList(false),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        ImageView(
                          src: AppImagePath.planet_bg_user_home,
                          fit: BoxFit.cover,
                          width: 1.sw,
                          height: 351.w,
                        ),
                        Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color:
                                        AppColor.white.withValues(alpha: 0.5),
                                    borderRadius: BorderRadius.circular(15.r),
                                  ),
                                  margin: EdgeInsets.only(top: 174.w),
                                  width: 336.w,
                                  height: 117.w,
                                ),
                                Positioned(
                                  left: 32.w,
                                  right: 32.w,
                                  top: 150.w,
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            children: [
                                              SizedBox(
                                                height: 70.w,
                                              ),
                                              Obx(() {
                                                return ImageView(
                                                  src: state.user.value.logo ??
                                                      '',
                                                  width: 60.w,
                                                  height: 60.w,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          30.r),
                                                );
                                              }),
                                              Container(
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: AppColor.white
                                                          .withValues(
                                                              alpha: 0.5),
                                                      width: 2.r),
                                                  shape: BoxShape.circle,
                                                ),
                                                width: 60.w,
                                                height: 60.w,
                                              ),
                                              Positioned(
                                                left: 0,
                                                right: 0,
                                                top: 40.w,
                                                child: Obx(() {
                                                  if (isEmpty(state
                                                      .user.value.onlineStats))
                                                    return Container();
                                                  return Container(
                                                    decoration: BoxDecoration(
                                                      color: AppColor.black
                                                          .withValues(
                                                              alpha: 0.7),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5.r),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Container(
                                                          width: 5.w,
                                                          height: 5.w,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: state
                                                                .user.value
                                                                .onlineStatsColor(),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        3.r),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 5.w,
                                                        ),
                                                        Text(
                                                          state.user.value
                                                              .onlineStatsStr(),
                                                          style: TextStyle(
                                                              fontSize: 12.w,
                                                              color: AppColor
                                                                  .white),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                }),
                                              )
                                            ],
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(top: 10.w),
                                            child: Obx(() {
                                              return Text(
                                                state.user.value.nickName ?? '',
                                                style: TextStyle(
                                                    fontSize: 14.w,
                                                    color:
                                                        AppColor.color_333333),
                                              );
                                            }),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(top: 10.w),
                                            decoration: BoxDecoration(
                                              color: AppColor.color_845ffe,
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                            ),
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 5.w,
                                            ),
                                            child: Obx(() {
                                              return Row(
                                                children: [
                                                  Icon(
                                                    state.user.value.gender == 1
                                                        ? Icons.woman_2_outlined
                                                        : Icons.man_2_outlined,
                                                    size: 15.w,
                                                    color: AppColor.white,
                                                  ),
                                                  Text(
                                                    '${state.user.value.age ?? 0}',
                                                    style: TextStyle(
                                                        fontSize: 12.w,
                                                        color: AppColor.white),
                                                  ),
                                                ],
                                              );
                                            }),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Obx(() {
                                            if (!state.user.value.isAuth())
                                              return Container();
                                            return Container(
                                              decoration: BoxDecoration(
                                                color: AppColor.color_F22F40,
                                                borderRadius:
                                                    BorderRadius.circular(10.r),
                                              ),
                                              margin:
                                                  EdgeInsets.only(top: 10.w),
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 4.w,
                                                  vertical: 2.w),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    AppImagePath
                                                        .planet_ic_authed,
                                                    width: 14.w,
                                                  ),
                                                  Text(
                                                    "已认证",
                                                    style: TextStyle(
                                                        fontSize: 10.sp,
                                                        color: AppColor.white),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10.w,
                                      ),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Obx(() {
                                          return Wrap(
                                            spacing: 14.w,
                                            runSpacing: 5.w,
                                            children: state.user.value.userTags
                                                    ?.map(
                                                        (e) => buildTagItem(e))
                                                    .toList() ??
                                                [],
                                          );
                                        }),
                                      ),
                                      SizedBox(
                                        height: 10.w,
                                      ),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Obx(() {
                                          return buildTagItem(
                                              state.user.value.personSign ??
                                                  '');
                                        }),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 32.w,
                            ),
                            Container(
                              width: 1.sw,
                              height: 43.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(15.r),
                                  topRight: Radius.circular(15.r),
                                ),
                                color: AppColor.white,
                              ),
                              child: Obx(() {
                                if (isEmpty(state.tabs.value) ||
                                    state.tabController == null)
                                  return Container();
                                return TabBar(
                                  labelStyle: TextStyle(
                                      fontSize: 14.w,
                                      color: AppColor.color_27d4d0,
                                      fontWeight: FontWeight.w500),
                                  unselectedLabelStyle: TextStyle(
                                      fontSize: 14.w,
                                      color: AppColor.color_666666,
                                      fontWeight: FontWeight.w500),
                                  tabs: state.tabs
                                      .map((tab) => Text(tab))
                                      .toList(),
                                  labelPadding: EdgeInsets.symmetric(
                                      horizontal: 10.w, vertical: 10.w),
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
                          if (state.user.value.hasFansGroup == true)
                            FansClubView(),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: 50.w,
            margin: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                WidgetUtils.buildButton(
                  "1V1裸聊",
                  fontSize: 14.w,
                  textColor: AppColor.white,
                  decoration: BoxDecoration(
                    color: AppColor.color_ff6969,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  width: 94.w,
                  height: 38.w,
                  onTap: logic.onTapVideoCall,
                ),
                Obx(() {
                  return WidgetUtils.buildButton(
                      state.user.value.attention == true ? "已关注" : "关注",
                      fontSize: 14.w,
                      textColor: AppColor.white,
                      decoration: BoxDecoration(
                        color: AppColor.color_24d4d0,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      onTap: () => logic.userAttention(),
                      width: 114.w,
                      height: 38.w);
                }),
                WidgetUtils.buildButton(
                  "",
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppImagePath.planet_ic_user_chat,
                        width: 16.w,
                        height: 16.w,
                      ),
                      SizedBox(
                        width: 4.w,
                      ),
                      Text(
                        "撩Ta",
                        style: TextStyle(fontSize: 14.w, color: AppColor.white),
                      ),
                    ],
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.color_24d4d0,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  width: 114.w,
                  height: 38.w,
                  onTap: () => Get.toChatPrivateMessage(state.userId),
                ),
              ],
            ),
          ).marginBottom(20.w)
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
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.w),
      child: Text(
        e,
        style: TextStyle(fontSize: 10.sp, color: AppColor.color_333333),
      ),
    );
  }
}
