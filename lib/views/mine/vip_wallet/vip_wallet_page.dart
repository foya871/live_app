import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:live_app/components/pay/enum_pay.dart';
import 'package:live_app/components/pay/model/gold_model.dart';
import 'package:live_app/components/pay/pay_utils.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/extension.dart';

import '../../../components/pay/pay_view.dart';
import 'vip_wallet_page_controller.dart';

class VipWalletPage extends GetView<VipWalletPageController> {
  const VipWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildAppBarView(),
                Obx(() => controller.tabIndex.value == 0
                    ? _buildVipTabView()
                    : _buildGoldTabView()),
              ],
            ),
          ),
        ),
        _buildBuyView(),
        20.verticalSpace,
      ],
    );
  }

  _buildAppBarView() {
    return AppBar(
      backgroundColor: AppColor.transparent,
      foregroundColor: AppColor.transparent,
      shadowColor: AppColor.transparent,
      centerTitle: true,
      title: Obx(() => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextView(
                text: "我的VIP",
                fontSize: controller.tabIndex.value == 0 ? 18.w : 16.w,
                color: controller.tabIndex.value == 0
                    ? AppColor.black
                    : AppColor.color_666666,
              ).onOpaqueTap(() => controller.tabIndex.value = 0),
              36.horizontalSpace,
              TextView(
                text: "充值金币",
                fontSize: controller.tabIndex.value == 1 ? 18.w : 16.w,
                color: controller.tabIndex.value == 1
                    ? AppColor.black
                    : AppColor.color_666666,
              ).onOpaqueTap(() => controller.tabIndex.value = 1),
            ],
          )),
      flexibleSpace: Obx(() => controller.tabIndex.value == 0
          ? _buildVipCardView()
          : _buildGoldView()),
      actions: [
        TextButton(
            onPressed: () => Get.toNamed(Routes.vipGoldRecord),
            child: TextView(
              text: "明细",
              color: AppColor.color_252525,
              fontSize: 14.w,
            )),
      ],
    );
  }

  _buildVipCardView() {
    return AppBgView(
        height: 260.w,
        imagePath: AppImagePath.mine_vip_vip_bg,
        alignment: Alignment.bottomCenter,
        child: CarouselSlider(
          options: CarouselOptions(
              autoPlay: false,
              height: 157.w,
              viewportFraction: 0.7,
              enlargeCenterPage: true,
              enlargeStrategy: CenterPageEnlargeStrategy.scale,
              pageSnapping: true,
              enableInfiniteScroll: true,
              initialPage: 2,
              onPageChanged: (index, reason) {
                controller.currentVipCard.value = controller.vipList[index];
              }),
          items: controller.vipList.map((item) {
            return AppBgView(
              height: 157.w,
              imagePath: controller.getVipTypeBg(item.cardType ?? 0),
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TextView(
                        text: '¥',
                        fontSize: 24.w,
                        color: AppColor.white,
                        fontWeight: FontWeight.w600,
                        textHeight: 1.1,
                      ),
                      TextView(
                        text: '${item.disPrice ?? 0}',
                        fontSize: 32.w,
                        color: AppColor.white,
                        fontWeight: FontWeight.w600,
                        textHeight: 1.1,
                      )
                    ],
                  ),
                  TextView(
                    text: "原价${item.price ?? 0}",
                    fontSize: 16.w,
                    color: AppColor.white,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: AppColor.white,
                    textHeight: 1.1,
                  ),
                  25.verticalSpace,
                ],
              ).paddingLeft(25.w),
            );
          }).toList(),
        ));
  }

  _buildGoldView() {
    return AppBgView(
        height: 370.w,
        imagePath: AppImagePath.mine_vip_gold_bg,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            AppBgView(
              height: 144.w,
              imagePath: AppImagePath.mine_vip_gold_info_bg,
              margin: EdgeInsets.symmetric(horizontal: 40.w),
              padding: EdgeInsets.symmetric(
                horizontal: 35.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.verticalSpace,
                  TextView(
                    text: '金币余额',
                    color: AppColor.color_40132D,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w600,
                  ),
                  Obx(() => TextView(
                        text: '${controller.userService.assets.gold ?? 0}',
                        color: AppColor.color_40132D,
                        fontSize: 26.w,
                        fontWeight: FontWeight.w500,
                      )),
                  const Spacer(),
                  Obx(() => TextView(
                        text:
                            '钻石 ${controller.userService.assets.diamond ?? 0}',
                        color: AppColor.color_40132D,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w600,
                      )),
                  3.verticalSpace,
                  Row(
                    children: [
                      AppBgView(
                        radius: 15.w,
                        border: Border.all(color: AppColor.color_40132D),
                        padding: EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 2.w),
                        text: '钻石仅可用于消费抵扣',
                        textSize: 9.w,
                        textColor: AppColor.color_40132D,
                      ),
                      const Spacer(),
                      TextView(
                        text: '1金币:1钻石',
                        color: AppColor.color_40132D,
                        fontSize: 9.w,
                      ),
                    ],
                  ),
                  20.verticalSpace,
                ],
              ),
            ),
            17.verticalSpace,
            ImageView(
              src: AppImagePath.mine_vip_gold_tip_bg,
              width: double.infinity,
              height: 76.w,
              borderRadius: BorderRadius.circular(8.w),
            ).marginHorizontal(20.w),
            17.verticalSpace,
          ],
        ));
  }

  _buildVipTabView() {
    return AppBgView(
      width: double.infinity,
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          14.verticalSpace,
          Row(
            children: [
              TextView(
                text: "开通VIP.专享12大权益",
                fontSize: 14.w,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
              const Spacer(),
              TextView(
                text: "VIP等级?",
                fontSize: 14.w,
                color: AppColor.color_666666,
              ).onTap(() {
                showAlertDialog(
                  Get.context!,
                  title: "VIP等级说明",
                  rightBgColor: AppColor.color_27d4d0,
                  content: Column(
                    children: [
                      TextView(
                        text: "1，VIP等级采用积分制，每消费1金币即可获 得1积分，等级越高享有权限越多\n"
                            "2，VIP等级及奖励：",
                        fontSize: 14.w,
                        color: AppColor.color_919192,
                      ),
                      10.verticalSpace,
                      const ImageView(
                        src: AppImagePath.mine_vip_grade_desc,
                      ),
                    ],
                  ),
                  isSingleButton: true,
                  showRightImageBg: false,
                  rightText: "朕知道了",
                );
              }),
            ],
          ).paddingHorizontal(12.w),
          14.verticalSpace,
          Divider(
            height: 1.w,
            color: AppColor.color_F0F0F0,
            thickness: 0,
          ),
          20.verticalSpace,
          Obx(() => ImageView(
                src: controller.getVipTypeDescBg(
                    controller.currentVipCard.value.cardType ?? 0),
                width: double.infinity,
              ).paddingHorizontal(12.w)),
          // 16.verticalSpace,
          // TextView(
          //   text: "支付方式",
          //   fontSize: 18.w,
          //   color: AppColor.black,
          //   fontWeight: FontWeight.w500,
          // ).paddingLeft(12.w),
          // 11.verticalSpace,
          // Obx(() => PayView(
          //       amount:
          //           (controller.currentVipCard.value.disPrice ?? 0).toDouble(),
          //       payId: controller.currentVipCard.value.cardId ?? 0,
          //       purType: PurTypeEnum.vip,
          //       payType: controller.currentVipCard.value.types ?? [],
          //       onPaySelected: (payModel) {
          //         controller.mCurrentVipPayType = payModel;
          //       },
          //     )),
          25.verticalSpace,
        ],
      ),
    );
  }

  _buildGoldTabView() {
    return AppBgView(
      width: double.infinity,
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          14.verticalSpace,
          TextView(
            text: "充值数量",
            fontSize: 14.w,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ).paddingHorizontal(12.w),
          14.verticalSpace,
          Divider(
            height: 1.w,
            color: AppColor.color_F0F0F0,
            thickness: 0,
          ),
          Obx(
            () => NoDataMasonryGridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 6.w,
              mainAxisSpacing: 14.w,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              itemBuilder: (context, index) => Obx(() => _buildGoldItemView(
                    controller.goldList[index],
                    controller.currentGoldCard.value ==
                        controller.goldList[index],
                  )),
              itemCount: controller.goldList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            ),
          ),
          // 16.verticalSpace,
          // TextView(
          //   text: "支付方式",
          //   fontSize: 18.w,
          //   color: AppColor.black,
          //   fontWeight: FontWeight.w500,
          // ).paddingLeft(12.w),
          // 11.verticalSpace,
          // Obx(() => PayView(
          //       amount:
          //           (controller.currentGoldCard.value.price ?? 0).toDouble(),
          //       payId: controller.currentGoldCard.value.goldId ?? 0,
          //       purType: PurTypeEnum.vip,
          //       payType: controller.currentGoldCard.value.types ?? [],
          //       onPaySelected: (payModel) {
          //         controller.mCurrentGoldPayType = payModel;
          //       },
          //     )),
          25.verticalSpace,
        ],
      ),
    );
  }

  _buildGoldItemView(GoldModel item, bool isChecked) {
    var free = "";
    if ((item.freeGoldNum ?? 0) > 0) {
      free = '送${item.freeGoldNum}金币';
    }
    if ((item.freeDiamond ?? 0) > 0) {
      free = '$free+${item.freeDiamond}钻石';
    }
    return AppBgView(
      backgroundColor:
          isChecked ? AppColor.color_EEFCFC : AppColor.color_F7F7F7,
      radius: 8.w,
      border: Border.all(
          color: isChecked ? AppColor.color_24d4d0 : AppColor.transparent,
          width: 1.w),
      onTap: () {
        controller.currentGoldCard.value = item;
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              free.isNotEmpty
                  ? AppBgView(
                      height: 17.w,
                      radius: 4.w,
                      backgroundColor: AppColor.color_FF4240,
                      padding: EdgeInsets.symmetric(horizontal: 7.w),
                      text: free,
                      textColor: AppColor.white,
                      textSize: 10.w,
                    )
                  : SizedBox(height: 17.w),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextView(
                text: "${item.goldNum ?? 0}",
                fontSize: 26.w,
                color: AppColor.color_252525,
                textHeight: 1,
              ),
              2.horizontalSpace,
              TextView(
                text: "金币",
                fontSize: 14.w,
                color: AppColor.color_40132D,
              ),
            ],
          ),
          6.verticalSpace,
          TextView(
            text: "¥${item.price ?? 0}",
            fontSize: 15.w,
            color: AppColor.color_858585,
          ),
          16.verticalSpace,
        ],
      ),
    );
  }

  _buildBuyView() {
    return Obx(() => AppBgView(
          width: double.infinity,
          imagePath: controller.tabIndex.value == 0
              ? AppImagePath.mine_vip_buy_vip_bg
              : AppImagePath.mine_vip_buy_gold_bg,
          alignment: Alignment.topLeft,
          height: 72.w,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.horizontalSpace,
              ImageView(
                src: AppImagePath.mine_vip_customer_service,
                width: 52.w,
                height: 57.w,
              ).onOpaqueTap(() => kOnLineService()),
              Expanded(
                  child: controller.tabIndex.value == 0
                      ? Center(
                          child: Row(
                            children: <Widget>[
                              30.horizontalSpace,
                              TextView(
                                text: "¥",
                                fontSize: 16.w,
                                color: AppColor.color_40132D,
                                fontWeight: FontWeight.w600,
                              ),
                              TextView(
                                text:
                                    "${controller.currentVipCard.value.disPrice ?? 0}",
                                fontSize: 26.w,
                                color: AppColor.color_40132D,
                              ),
                              7.horizontalSpace,
                              TextView(
                                text:
                                    "原价${controller.currentVipCard.value.price ?? 0}",
                                fontSize: 15.w,
                                color: AppColor.color_40132D,
                                decoration: TextDecoration.lineThrough,
                                decorationColor: AppColor.color_40132D,
                              ),
                              const Spacer(),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextView(
                                    text: "立即开通",
                                    fontSize: 15.w,
                                    color: AppColor.color_40132D,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  TextView(
                                    text:
                                        "${(controller.getVipTypePrice(controller.currentVipCard.value.cardType ?? 0)).toStringAsFixed(2)}/天",
                                    fontSize: 12.w,
                                    color: AppColor.color_40132D,
                                  ),
                                ],
                              ).paddingRight(15.w),
                            ],
                          ).paddingTop(15.w),
                        ).onOpaqueTap(() {
                          _showPayDialog(0);
                          // PayUtils.checkPay(
                          //   amount:
                          //       (controller.currentVipCard.value.disPrice ?? 0)
                          //           .toDouble(),
                          //   payNumber: 1,
                          //   purType: PurTypeEnum.vip,
                          //   source: 0,
                          //   payId: controller.currentVipCard.value.cardId ?? 0,
                          //   balance: controller.userService.assets.bala ?? 0,
                          //   currentPayType: controller.mCurrentVipPayType,
                          //   onSuccess: () {
                          //     controller.userService.updateAll();
                          //   },
                          // );
                        })
                      : AppBgView(
                          margin: EdgeInsets.only(top: 15.w, left: 30.w),
                          text: "立即充值",
                          textSize: 25.w,
                          textColor: AppColor.white,
                          fontWeight: FontWeight.w500,
                          onTap: () {
                            _showPayDialog(1);
                            // PayUtils.checkPay(
                            //   amount:
                            //       (controller.currentGoldCard.value.price ?? 0)
                            //           .toDouble(),
                            //   payNumber: 1,
                            //   purType: PurTypeEnum.gold,
                            //   source: 0,
                            //   payId:
                            //       controller.currentGoldCard.value.goldId ?? 0,
                            //   balance: controller.userService.assets.bala ?? 0,
                            //   currentPayType: controller.mCurrentGoldPayType,
                            //   onSuccess: () {
                            //     controller.userService.updateAll();
                            //   },
                            // );
                          },
                        )),
            ],
          ),
        ));
  }

  _showPayDialog(int type) {
    Get.bottomSheet(
      isScrollControlled: true,
      PayView(
        amount: type == 0
            ? (controller.currentVipCard.value.disPrice ?? 0).toDouble()
            : (controller.currentGoldCard.value.price ?? 0).toDouble(),
        payId: type == 0
            ? controller.currentVipCard.value.cardId ?? 0
            : controller.currentGoldCard.value.goldId ?? 0,
        purType: type == 0 ? PurTypeEnum.vip : PurTypeEnum.gold,
        payType: type == 0
            ? controller.currentVipCard.value.types ?? []
            : controller.currentGoldCard.value.types ?? [],
        isShowBalance: true,
      ),
    );
  }
}
