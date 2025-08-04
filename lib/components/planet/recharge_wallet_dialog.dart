import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:live_app/components/pay/enum_pay.dart';
import 'package:live_app/components/pay/pay_view.dart';
import 'package:live_app/utils/extension.dart';

import '../../assets/app_color.dart';
import '../../http/api/api.dart';
import '../../utils/color.dart';
import '../pay/model/gold_model.dart';
import '../text_view.dart';

class RechargeWalletDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => StateRechargeWallet();
}

class StateRechargeWallet extends State<RechargeWalletDialog> {
  RxList<GoldModel> goldList = <GoldModel>[].obs;
  Rx<GoldModel> currentGoldCard = GoldModel().obs;

  @override
  void initState() {
    getWalletDetail();
    super.initState();
  }

  void getWalletDetail() {
    Api.getVipGoldCards(isRecommend: true).then((result) {
      if (result != null) {
        goldList.assignAll(result.goldVipList ?? []);
        if (goldList.isNotEmpty) {
          currentGoldCard.value = goldList.first;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBgView(
          backgroundColor: COLOR.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.w),
            topRight: Radius.circular(20.w),
          ),
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleView(),
              Container(color: COLOR.color_e1e1e1, height: 1),
              8.verticalSpace,
              Center(
                child: TextView(
                  text: '若订单有几分钱差异，属正常现象请放心付款。',
                  fontSize: 12.w,
                  color: COLOR.color_999999,
                ),
              ),
              25.verticalSpace,
              _buildGoldView(),
              20.verticalSpace,
              TextView(
                text: "支付方式",
                fontSize: 14.w,
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              15.verticalSpace,
              _buildPayView(),
            ],
          ),
        ),
      ],
    );
  }

  _buildTitleView() {
    return SizedBox(
      height: 66.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.close, color: COLOR.transparent, size: 24.w),
          const Spacer(),
          TextView(
            text: "金币充值",
            fontSize: 16.w,
            color: COLOR.color_282828,
            fontWeight: FontWeight.w500,
          ),
          const Spacer(),
          Icon(
            Icons.close,
            color: COLOR.color_999999,
            size: 24.w,
          ).onOpaqueTap(() => Get.back()),
        ],
      ),
    );
  }

  _buildGoldView() {
    return Obx(() => NoDataMasonryGridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 6.w,
          mainAxisSpacing: 14.w,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          itemBuilder: (context, index) => Obx(() => _buildGoldItemView(
                goldList[index],
                currentGoldCard.value == goldList[index],
              )),
          itemCount: goldList.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
        ));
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
        currentGoldCard.value = item;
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

  _buildPayView(){
    return Obx(() => PayView(
      isFromDialog: true,
      amount:
      (currentGoldCard.value.price ?? 0).toDouble(),
      payId: currentGoldCard.value.goldId ?? 0,
      purType: PurTypeEnum.vip,
      payType: currentGoldCard.value.types ?? [],
      onPaySelected: (payModel) {
        // controller.mCurrentGoldPayType = payModel;
      },
    ));
  }
}
