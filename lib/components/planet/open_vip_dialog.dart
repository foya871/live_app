import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/widget_utils.dart';
import '../../assets/app_color.dart';
import '../../http/api/api.dart';
import '../../services/user_service.dart';
import '../../utils/enum.dart';
import '../pay/model/recharge_type_model.dart';
import '../pay/model/vip_model.dart';
import '../pay/pay_utils.dart';

class OpenVipDialog extends StatefulWidget {
  const OpenVipDialog({super.key});

  @override
  State<StatefulWidget> createState() => StateOpenVipDialog();
}

class StateOpenVipDialog extends State<OpenVipDialog> {
  Timer? timer;

  @override
  void initState() {
    getVipDetail();
    super.initState();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  var vipmodel = Rx<VipModel?>(null);

  void getVipDetail() {
    Api.getVipGoldCards(isRecommend: true).then((result) {
      if (notEmpty(result?.vipCardList)) {
        vipmodel.value = result?.vipCardList?.first;
        vipmodel.refresh();
        if (vipmodel.value?.isDeduct == true &&
            notEmpty(vipmodel.value?.expiredTime)) {
          timer = Timer.periodic(const Duration(seconds: 1), (t) {
            if (vipmodel.value!.expiredTime! > 0) {
              vipmodel.value!.expiredTime = vipmodel.value!.expiredTime! - 1;
              vipmodel.refresh();
            } else {
              timer?.cancel();
            }
          });
        }
      }
    });
  }

  Widget _buildClose() => Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () => Get.back(result: false),
            child: Padding(
              padding: EdgeInsets.all(10.w),
              child: Icon(
                Icons.close,
                size: 30.w,
                color: AppColor.color_4B4B4B,
              ),
            ),
          ),
        ],
      );

  Widget _buildTitle() => Text(
        "您还不是会员，开通会员享功能权限",
        style: TextStyle(
          fontSize: 15.w,
          color: AppColor.black,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildDesc() => Text(
        "开通会员每日大量会员资源免费看，更有超多会员权限等你来...",
        style: TextStyle(fontSize: 14.w, color: AppColor.color_919192),
        textAlign: TextAlign.center,
      );

  Widget _buildVipRecommend() => Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.w),
              border: Border.all(color: AppColor.color_ff8e00, width: 1.w),
            ),
            margin: EdgeInsets.only(top: 5.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColor.color_fff6e2,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8.w),
                          bottomLeft: Radius.circular(8.w))),
                  padding: EdgeInsets.all(10.w),
                  child: Column(
                    children: [
                      Image.asset(
                        AppImagePath.planet_ic_week_vip,
                        width: 34.w,
                      ),
                      Obx(() {
                        if (isEmpty(vipmodel.value)) return Container();
                        return Text(
                          vipmodel.value?.cardName ?? '',
                          style: TextStyle(
                              fontSize: 14.w, color: AppColor.color_ff8e00),
                        );
                      }),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      Obx(() {
                        if (isEmpty(vipmodel.value)) return Container();
                        return Text(
                          "¥${vipmodel.value?.disPrice ?? 0}",
                          style: TextStyle(
                              fontSize: 32.w,
                              color: AppColor.black,
                              fontWeight: FontWeight.bold),
                        );
                      }),
                      Obx(() {
                        if (isEmpty(vipmodel.value)) return Container();
                        return Text(
                          "原价¥${vipmodel.value?.price ?? 0}",
                          style: TextStyle(
                            fontSize: 14.w,
                            color: AppColor.black,
                            decoration: TextDecoration.lineThrough, // 核心参数：中划线
                            decorationColor: AppColor.black, // 线条颜色
                            decorationThickness: 2.0, // 线条粗细
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            child: Obx(() {
              if (vipmodel.value?.isDeduct != true) return Container();
              return Container(
                decoration: BoxDecoration(
                    color: AppColor.color_ff8e00,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8.r),
                        bottomRight: Radius.circular(8.r))),
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                child: Text(
                  "限时优惠倒计时：${Utils.secondsToTime(vipmodel.value!.expiredTime)}",
                  style: TextStyle(fontSize: 8.sp, color: AppColor.white),
                ),
              );
            }),
          ),
        ],
      );

  Widget _buildOneVipFuLi(String assets) => Image.asset(
        assets,
        width: 54.w,
        height: 83.w,
      );

  Widget _buildVipFuLi() => Column(
        children: [
          Text(
            '—— 会员专属福利——',
            style: TextStyle(
              color: COLOR.color_57301D,
              fontSize: 14.w,
              fontWeight: FontWeight.w600,
            ),
          ).marginOnly(bottom: 18.w),
          Image.asset(
            AppImagePath.planet_vip_fuli,
            width: double.infinity,
            height: 83.w,
          )
        ],
      );

  Widget _buildButtons() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          WidgetUtils.buildButton("查看更多",
              textColor: AppColor.color_ff6e67,
              width: 121.w,
              height: 38.w,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: AppColor.color_ff6e67, width: 1.w)),
              onTap: () => Get.toVip()),
          WidgetUtils.buildButton("立即开通",
              textColor: AppColor.white,
              width: 121.w,
              height: 38.w,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.w),
                color: AppColor.color_ff7e5d,
              ),
              onTap: () => toPay()),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(18.r),
            ),
            padding: EdgeInsets.all(20.w),
            margin: EdgeInsets.only(top: 20.w),
            width: 300.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildClose(),
                10.verticalSpaceFromWidth,
                _buildTitle(),
                10.verticalSpaceFromWidth,
                _buildDesc().paddingHorizontal(16.w),
                10.verticalSpaceFromWidth,
                _buildVipRecommend(),
                24.verticalSpaceFromWidth,
                _buildVipFuLi(),
                24.verticalSpaceFromWidth,
                _buildButtons(),
              ],
            ),
          ),
          Positioned(
            width: 131.w,
            left: 85.w,
            child: Image.asset(
              AppImagePath.planet_ic_vip_card,
              width: 131.w,
            ),
          ),
        ],
      ),
    );
  }

  void toPay() {
    if (isEmpty(vipmodel.value)) return;
    final userService = Get.find<UserService>();
    PayUtils.checkPay(
      amount: (vipmodel.value?.disPrice ?? 0).toDouble(),
      payNumber: 1,
      purType: PurTypeEnum.vip,
      source: 0,
      payId: vipmodel.value?.cardId ?? 0,
      balance: userService.assets.bala ?? 0,
      currentPayType: RechargeTypeModel.fromJson(
        Map<String, dynamic>.from({
          "payMent": '1001',
          "name": '支付宝',
          "type": 1,
        }),
      ),
      onSuccess: () {
        Get.back();
        userService.updateAll();
      },
    );
  }
}
