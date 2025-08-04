import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/views/planet/user_home/user_home_logic.dart';
import 'package:live_app/views/planet/user_home/user_home_state.dart';

import '../../../assets/app_color.dart';
import '../../../components/diolog/dialog.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/planet/dynamic_model.dart';
import '../../../utils/utils.dart';
import '../../../utils/widget_utils.dart';

class FansClubView extends StatelessWidget {
  var controller = StreamController<double>();
  final UserHomeLogic logic = Get.put(UserHomeLogic());
  final UserHomeState state = Get.find<UserHomeLogic>().state;

  @override
  Widget build(BuildContext context) {
    // 在布局完成后打印高度
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.add(context.size?.height ?? 0);
    });
    return Stack(
      children: [
        Obx(() {
          return Column(children: [
            if (isEmpty(state.list))
              Container(
                margin: EdgeInsets.only(top: 50.h),
                child: const NoData(),
              ),
            ...state.list.map((e) => buildDynamicItem(e)),
          ]);
        }),
        Obx(() {
          if (state.user.value.fansMember == true) {
            return Column(children: [
              if (isEmpty(state.list))
                Container(
                  margin: EdgeInsets.only(top: 50.h),
                  child: const NoData(),
                ),
              ...state.list.map((e) => buildDynamicItem(e)),
            ]);
          }
          return ClipRect(
            child: BackdropFilter(
              // 模糊过滤器
              filter: ImageFilter.blur(
                sigmaX: 22,
                sigmaY: 22,
              ),
              // blendMode: BlendMode.srcATop,
              child: StreamBuilder(
                  stream: controller.stream,
                  builder: (context, snapshot) {
                    return Container(
                      color: Colors.white.withAlpha(0xAF),
                      child: SizedBox(height: snapshot.data ?? 0, width: 1.sw),
                    );
                  }),
            ),
          );
        }),
        Positioned(
          left: 0,
          right: 0,
          top: 10.h,
          child: Obx(() {
            if (state.user.value.fansMember = true) return Container();
            return GestureDetector(
              onTap: () =>
                  DialogUtils.showFansJoinDialog(state.userId).then((result) {
                if (result == true) {
                  logic.loadData();

                  ///刷新数据
                  if (!context.mounted) return;
                  showAlertDialog(context,
                      title: "恭喜您加入${state.user.value.nickName ?? 0}粉丝团成功",
                      leftText: "看更多",
                      rightText: "查看专属群聊", onRightButton: () {
                    /// todo 跳转到专属群聊页面
                    Get.toChatGroupMessage(
                        state.user.value.tencentGroupId ?? '');
                  });
                }
              }),
              child: Container(
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(AppImagePath.planet_bg_fans_wall),
                    fit: BoxFit.fill,
                  ),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                height: 60.h,
                child: Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Obx(() {
                          return Text(
                            "Ta的粉丝团 已有${state.user.value.bu ?? 0}人加入\n加入粉丝团看专属内容",
                            style: TextStyle(
                                fontSize: 14.w, color: AppColor.white),
                          );
                        }),
                      ),
                    ),
                    Container(
                      width: 110.w,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget buildDynamicItem(DynamicModel item) {
    return Container(
      margin: EdgeInsets.only(left: 12.w, right: 12.w, top: 12.h),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              item.title ?? '',
              style: TextStyle(fontSize: 12.w, color: AppColor.color_b4b5b9),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 4.w,
              runSpacing: 4.w,
              children: item.coverImg
                      ?.asMap()
                      .entries
                      .map((e) => buildPictureItem(e.value,
                          length: e.key == 3 ? 4 : null))
                      .toList() ??
                  [],
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              Utils.dateAgo(item.checkAt ?? ''),
              style: TextStyle(fontSize: 10.sp, color: AppColor.color_7e7e7e),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 14.w,
              runSpacing: 5.h,
              children: item.userTags
                      ?.map((e) => Text(
                            e,
                            style: TextStyle(
                                fontSize: 11.sp, color: AppColor.color_27d4d0),
                          ))
                      .toList() ??
                  [],
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Divider(height: 1.h, color: AppColor.color_F0F0F0),
        ],
      ),
    );
  }

  Widget buildPictureItem(String e, {int? length}) {
    return Stack(
      children: [
        ImageView(
          src: e,
          width: 166.w,
          height: 98.h,
          borderRadius: BorderRadius.circular(4.r),
        ),
        Positioned(
          right: 5.w,
          bottom: 5.w,
          child: Visibility(
            visible: length != null,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 8.w,
              ),
              decoration: BoxDecoration(
                color: AppColor.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(2.r),
              ),
              child: Text(
                "+$length",
                style: TextStyle(fontSize: 12.w, color: AppColor.white),
              ),
            ),
          ),
        )
      ],
    );
  }
}
