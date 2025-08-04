import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/utils.dart';
import 'package:screenshot/screenshot.dart';

import '../../assets/app_color.dart';
import '../../http/api/api.dart';
import '../../model/mine/ticket_model.dart';
import '../../utils/widget_utils.dart';
import '../diolog/dialog.dart';
import '../diolog/loading/loading_view.dart';

class FansJoinDialog extends StatefulWidget {
  final int userId;
  FansJoinDialog(this.userId);

  @override
  State<StatefulWidget> createState() => StateFansJoinDialog();
}

class StateFansJoinDialog extends State<FansJoinDialog> {
  ///默认选择的充值卡
  var selectIndex = 0.obs;

  ///金币余额
  var gold = 0.0;

  ///钻石余额
  var diamond = 0.0;

  var tickets = RxList<TicketModel>.empty(growable: true);

  @override
  void initState() {
    var asset = Get.find<UserService>().assets;
    gold = asset.gold ?? 0;
    diamond = asset.diamond ?? 0;
    getTicketList();
    super.initState();
  }

  void getTicketList() {
    Api.getTicketList(widget.userId).then((result) {
      tickets.assignAll(result ?? []);
    });
  }

  void joinGroup() async {
    if (isEmpty(tickets)) return;
    var price = tickets[selectIndex.value].ticketPrice ?? 0;
    final ok = Get.find<UserService>().checkGold(price);
    if (!ok) {
      showAlertDialog(Get.context!,
          title:
              '余额不足,开通${tickets[selectIndex.value].getTicketTypeStr()}需要$price金币才能加入粉丝团',
          rightText: "去充值",
          onRightButton: () => Get.toWallet());
    } else {
      final resp = await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            return await Api.fansGroupJoin(
                tickets[selectIndex.value].userId ?? 0,
                tickets[selectIndex.value].ticketType ?? 0);
          });
      if (resp) {
        Get.back(result: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18.r), topRight: Radius.circular(18.r)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 25.h),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18.r),
                          topRight: Radius.circular(18.r)),
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(top: 35.h),
                    child: Text(
                      "加入粉丝团",
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColor.color_282828,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  Center(
                    child: ImageView(
                      src: AppImagePath.planet_ic_fans_heart,
                      width: 84.w,
                      height: 57.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                ],
              ),
              Container(
                color: AppColor.white,
                child: Column(
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    Divider(
                      color: AppColor.color_F0F0F0,
                      height: 1.h,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 12.w),
                      child: Text(
                        "支付方式",
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Obx(() {
                        return Wrap(
                          spacing: 6.w,
                          runSpacing: 6.w,
                          children: tickets
                              .asMap()
                              .entries
                              .map((value) => buildCardType(
                                  value.key,
                                  value.value.ticketPrice ?? 0,
                                  value.value.getTicketTypeStr()))
                              .toList(),
                        );
                      }),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 12.w),
                      child: Text(
                        "粉丝团",
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Wrap(
                        spacing: 28.w,
                        runSpacing: 28.w,
                        children: [
                          buildFansRights(
                              AppImagePath.planet_ic_fans_chat, "私聊", "无限发消息"),
                          buildFansRights(AppImagePath.planet_ic_fans_rate,
                              "折扣限免", "1v1九折优惠"),
                          buildFansRights(
                              AppImagePath.planet_ic_fans_res, "粉丝团资源", "免费浏览"),
                          buildFansRights(AppImagePath.planet_ic_fans_pair,
                              "优先匹配", "1v1优先匹配"),
                          buildFansRights(AppImagePath.planet_ic_fans_logo,
                              "专属标识", "1v1通话标识"),
                          buildFansRights(
                              AppImagePath.planet_ic_fans_tag, "个性标识", "群个性标识"),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Center(
                      child: WidgetUtils.buildButton("加入粉丝团",
                          width: 282.w,
                          height: 38.h,
                          fontSize: 14.sp,
                          textColor: AppColor.white,
                          decoration: BoxDecoration(
                            color: AppColor.color_feb197,
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          onTap: () => joinGroup()),
                    ),
                    SizedBox(
                      height: 6.h,
                    ),
                    Text.rich(TextSpan(children: [
                      TextSpan(
                          text: "钱包金币：$gold ",
                          style: TextStyle(
                              fontSize: 14.sp, color: AppColor.color_a4a4a4)),
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: () {
                            Get.back();
                            Get.toWallet();
                          },
                          child: Text(
                            "去充值 >",
                            style: TextStyle(
                                fontSize: 15.sp, color: AppColor.color_27d4d0),
                          ),
                        ),
                      ),
                    ])),
                    SizedBox(
                      height: 5.h,
                    ),
                    Text(
                      "钱包钻石(仅抵扣)：$diamond",
                      style: TextStyle(
                          fontSize: 12.sp, color: AppColor.color_a4a4a4),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCardType(int index, int price, String title) {
    var select = selectIndex.value == index;
    return GestureDetector(
      onTap: () {
        selectIndex.value = index;
      },
      child: Container(
        width: 108.w,
        height: 90.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: select ? AppColor.color_ffe9e8 : AppColor.color_F7F7F7,
          border: Border.all(
              color: select ? AppColor.color_F43670 : AppColor.color_F7F7F7),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text.rich(TextSpan(children: [
              TextSpan(
                  text: "$price",
                  style: TextStyle(
                      fontSize: 26.sp,
                      color: select
                          ? AppColor.color_F43670
                          : AppColor.color_262626)),
              TextSpan(
                  text: "金币",
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: select
                          ? AppColor.color_F43670
                          : AppColor.color_40132D)),
            ])),
            Text(title,
                style: TextStyle(
                    fontSize: 15.sp,
                    color: select
                        ? AppColor.color_F43670
                        : AppColor.color_858585)),
          ],
        ),
      ),
    );
  }

  Widget buildFansRights(String icon, String title, String desc) {
    return Column(
      children: [
        ImageView(
          src: icon,
          width: 44.w,
          height: 44.w,
        ),
        SizedBox(
          height: 5.h,
        ),
        Text(
          title,
          style: TextStyle(fontSize: 11.sp, color: AppColor.color_614b48),
        ),
        Text(
          desc,
          style: TextStyle(fontSize: 11.sp, color: AppColor.color_fe92e2),
        ),
      ],
    );
  }
}
