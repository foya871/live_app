import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/check_in/check_in_daily_benefits_model.dart';
import 'package:live_app/model/check_in/check_in_gift_model.dart';
import 'package:live_app/model/check_in/check_in_model.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/logger.dart';
import 'package:tuple/tuple.dart';

import '../../../components/diolog/loading/loading_view.dart';
import 'check_in_page_controller.dart';

class CheckInPage extends GetView<CheckInPageController> {
  const CheckInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_F5F5F5,
      body: _bodyView(),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          ///签到列表
          _buildHeaderView(),
          12.verticalSpace,

          ///签到按钮
          _buildCheckInButton(),
          10.verticalSpace,
          TextView(
            text: "钻石可购买海量资源，记得每天都来哟…",
            color: AppColor.color_474747,
            fontSize: 12.w,
            fontWeight: FontWeight.w500,
          ),
          20.verticalSpace,

          ///每日福利
          _buildDailyBenefitsView(),
        ],
      ),
    );
  }

  ///AppBar
  _buildHeaderView() {
    return AppBgView(
      imagePath: AppImagePath.mine_check_in_head_bg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppBar(
            shadowColor: Colors.transparent,
            backgroundColor: Colors.transparent,
            centerTitle: true,
            iconTheme: const IconThemeData(color: AppColor.white),
            title: ImageView(
              src: AppImagePath.mine_check_in_title,
              width: 160.w,
              fit: BoxFit.fill,
            ),
            actions: [
              TextView(
                text: "签到明细",
                color: AppColor.white,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ).onOpaqueTap(() {
                Get.toNamed(Routes.rewardDetails);
              }),
              14.horizontalSpace,
            ],
          ),
          35.verticalSpace,
          Obx(() => TextView(
                text: "已签到${controller.checkInInfo.value.checkinDays ?? 0}天",
                fontSize: 14.w,
                color: AppColor.white,
                fontWeight: FontWeight.w500,
              ).marginLeft(15.w)),
          5.verticalSpace,
          _buildCheckInPrizeView(),
        ],
      ),
    );
  }

  ///签到奖品列表
  _buildCheckInPrizeView() {
    return AppBgView(
      height: 280.w,
      radius: 8.w,
      imagePath: AppImagePath.mine_check_in_grid_bg,
      margin: EdgeInsets.symmetric(horizontal: 11.w),
      child: Column(
        children: [
          25.verticalSpace,
          SizedBox(
            height: 120.w,
            child: Obx(() => ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.checkInResList.isNotEmpty ? 4 : 0,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return _buildPrizeItemView(
                        controller.checkInResList[index]);
                  },
                  separatorBuilder: (context, index) => 7.horizontalSpace,
                )),
          ),
          5.verticalSpace,
          SizedBox(
            height: 120.w,
            child: Obx(() => (controller.checkInResList.length < 7)
                ? const SizedBox.shrink()
                : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.checkInResList.isNotEmpty ? 3 : 0,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return _buildPrizeItemView(
                        controller.checkInResList[index + 4],
                        isFlexTwo: index == 2,
                      );
                    },
                    separatorBuilder: (context, index) => 7.horizontalSpace,
                  )),
          ),
        ],
      ),
    );
  }

  _buildPrizeItemView(CheckinResList item, {bool isFlexTwo = false}) {
    var gift1 = '';
    var gift2 = "";
    final gifts = item.checkInGifts ?? [];
    if (gifts.isNotEmpty) {
      gift1 = '${gifts.first.giftName ?? ""}*${gifts.first.giftNum ?? 0}';
    }
    if (gifts.length > 1) {
      gift2 = '\n${gifts.last.giftName ?? ""}*${gifts.last.giftNum ?? 0}';
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextView(
          text: item.desc ?? "",
          color: AppColor.color_161616,
          fontSize: 12.w,
        ),
        5.verticalSpace,
        AppBgView(
          width: isFlexTwo ? 155.w : 74.w,
          height: 90.w,
          backgroundColor: item.checkinType == 1
              ? const Color(0xfffb903e)
              : item.checkinType == 2
                  ? const Color(0xffffd8b6)
                  : const Color(0xffececec),
          radius: 8.w,
          padding: EdgeInsets.all(5.w),
          text: '$gift1$gift2',
          textAlign: TextAlign.center,
          textSize: 12.w,
          textColor: item.checkinType == 1
              ? const Color(0xfffff2cd)
              : item.checkinType == 2
                  ? const Color(0xff7c5c00)
                  : AppColor.black,
        ),
      ],
    );
  }

  ///签到按钮
  _buildCheckInButton() {
    return Obx(() => AppBgView(
          height: 38.w,
          radius: 19.w,
          backgroundColor: controller.checkInInfo.value.checked == true
              ? AppColor.color_F75159
              : COLOR.color_B5B5B5,
          text: controller.checkInInfo.value.checked == true ? "立即签到" : "已签到",
          margin: EdgeInsets.symmetric(horizontal: 50.w),
          textSize: 16.w,
          textColor: COLOR.white,
          onTap: () {
            if (controller.checkInInfo.value.checked == true) {
              LoadingView.singleton.wrap(
                  context: Get.context!,
                  asyncFunction: () async {
                    Api.checkInStart().then((value) {
                      if (value) {
                        controller.getCheckInInfo();
                        List<CheckInGiftModel> gifts = [];
                        if (controller.currentGifts.isNotEmpty) {
                          gifts.add(controller.currentGifts.first);
                          if (controller.currentGifts.length > 1) {
                            gifts.add(controller.currentGifts.last);
                          }
                        }
                        showCheckInRewardDialog(gifts);
                      }
                    });
                  });
            } else {
              SmartDialog.showToast("今日已签到");
            }
          },
        ));
  }

  ///每日福利
  _buildDailyBenefitsView() {
    return AppBgView(
      radius: 8.w,
      backgroundColor: AppColor.white,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        children: [
          20.verticalSpace,
          TextView(
            text: "每日福利",
            fontSize: 16.w,
            color: COLOR.black,
            fontWeight: FontWeight.w500,
          ),
          Obx(() => ListView.separated(
                itemCount: controller.dailyBenefits.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.w),
                itemBuilder: (context, index) {
                  return _buildItemTaskView(controller.dailyBenefits[index]);
                },
                separatorBuilder: (context, index) => 10.verticalSpace,
              )),
        ],
      ),
    );
  }

  _buildItemTaskView(CheckInDailyBenefitsModel item) {
    return SizedBox(
      height: 46.w,
      child: Row(
        children: [
          ImageView(
            src: item.loge ?? "",
            width: 46.w,
            height: 46.w,
            borderRadius: BorderRadius.circular(23.w),
            fit: BoxFit.fill,
          ),
          10.horizontalSpace,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: item.dailyBenefitName ?? "",
                  color: AppColor.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w600,
                ),
                TextView(
                  text: controller.getGiftToString(item.checkinGiftList ?? []),
                  fontSize: 12.w,
                  color: AppColor.color_666666,
                ),
              ],
            ),
          ),
          AppBgView(
            width: 60.w,
            height: 26.w,
            radius: 13.w,
            backgroundColor: item.whetherStatus == 3
                ? AppColor.color_B5B5B5
                : item.whetherStatus == 1 || item.dailyBenefitName == '每日启动app'
                    ? const Color(0xfffb903e)
                    : AppColor.color_F75159,
            text: item.whetherStatus == 3
                ? "已领取"
                : item.whetherStatus == 1 || item.dailyBenefitName == '每日启动app'
                    ? "可领取"
                    : "未完成",
            textColor: item.whetherStatus == 3
                ? AppColor.color_474747
                : AppColor.white,
            textSize: 12.w,
            onTap: () {
              if (item.whetherStatus == 1 ||
                  (item.dailyBenefitName == '每日启动app' &&
                      item.whetherStatus == 2)) {
                LoadingView.singleton.wrap(
                    context: Get.context!,
                    asyncFunction: () async {
                      Api.getDailyBenefitsPrizes(item.id ?? "").then((value) {
                        if (value) {
                          controller.getDailyBenefitsData();
                          final itemGifts = item.checkinGiftList ?? [];
                          List<CheckInGiftModel> gifts = [];
                          if (itemGifts.isNotEmpty) {
                            gifts.add(itemGifts.first);
                            if (itemGifts.length > 1) {
                              gifts.add(itemGifts.last);
                            }
                          }
                          showCheckInRewardDialog(gifts);
                        }
                      });
                    });
              }
            },
          ),
        ],
      ),
    );
  }

  showCheckInRewardDialog(List<CheckInGiftModel> gifts) {
    List<Tuple3<String, String, String>> list = [];
    if (gifts.isNotEmpty) {
      for (var element in gifts) {
        final image = element.type == 3
            ? element.giftImg ?? ""
            : controller.getDialogImagePath(element.giftId ?? "");
        final desc = element.type == 3
            ? "可在视频通话、聊天中打赏"
            : controller.getRewardDesc(element.giftId ?? "");
        list.add(Tuple3(
          image,
          "${element.giftName ?? ""}*${element.giftNum ?? 0}",
          desc,
        ));
      }
    }
    controller.userService.updateAll();
    showAlertDialog(
      Get.context!,
      clickMaskDismiss: true,
      backgroundColor: AppColor.transparent,
      backgroundImage: AppImagePath.dialog_check_in_reward_bg,
      fit: BoxFit.fill,
      topSpace: 80.verticalSpace,
      title: "恭喜你获得奖励",
      titleSpace: 3.verticalSpace,
      content: checkInRewardDialog(list),
      isSingleButton: true,
      rightText: "开心收下",
    );
  }

  ///签到奖励
  checkInRewardDialog(List<Tuple3<String, String, String>> list) {
    if (list.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        TextView(
          text: "再接再厉，搬砖赚取一个亿！",
          fontSize: 14.w,
          color: AppColor.color_919192,
        ),
        20.verticalSpace,
        ListView.separated(
          itemCount: list.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final item = list[index];
            return AppBgView(
              height: 68.w,
              radius: 12.w,
              backgroundColor: AppColor.color_eafafb,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                children: [
                  ImageView(
                    src: item.item1,
                    width: 54.w,
                    height: 54.w,
                  ),
                  10.horizontalSpace,
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: item.item2,
                          color: AppColor.color_333333,
                          fontSize: 14.w,
                        ),
                        TextView(
                          text: item.item3,
                          color: AppColor.color_666666,
                          fontSize: 12.w,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) => 10.verticalSpace,
        ),
      ],
    );
  }
}
