import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/divider/default_divider.dart';
import 'package:live_app/components/image_view.dart';

import '../../../../assets/app_color.dart';
import '../../../../components/app_bg_view.dart';
import '../../../../components/pay/model/gold_model.dart';
import '../../../../components/pay/pay_view.dart';
import '../../../../components/safe_state.dart';
import '../../../../components/text_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/ad_jump.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';

class GoldTab extends StatefulWidget {
  final List<GoldModel> goldList;
  final double topHeight;

  const GoldTab(this.goldList, {super.key, required this.topHeight});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<GoldTab> {
  final userService = Get.find<UserService>();
  late GoldModel _selectedModel;

  @override
  void initState() {
    super.initState();
    _selectedModel = widget.goldList.firstOrNull ?? GoldModel.empty();
  }

  Widget _buildGoldView() {
    return AppBgView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          AppBgView(
            height: 144.w,
            imagePath: AppImagePath.mine_vip_gold_info_bg,
            margin: EdgeInsets.symmetric(horizontal: 40.w),
            padding: EdgeInsets.symmetric(horizontal: 35.w),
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
                Obx(
                  () => TextView(
                    text: '${userService.assets.gold ?? 0}',
                    color: AppColor.color_40132D,
                    fontSize: 26.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Obx(
                  () => TextView(
                    text: '钻石 ${userService.assets.diamond ?? 0}',
                    color: AppColor.color_40132D,
                    fontSize: 12.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                3.verticalSpace,
                Row(
                  children: [
                    // AppBgView(
                    //   radius: 15.w,
                    //   border: Border.all(color: AppColor.color_40132D),
                    //   padding:
                    //       EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.w),
                    //   text: '钻石仅可用于消费抵扣',
                    //   textSize: 9.w,
                    //   textColor: AppColor.color_40132D,
                    // ),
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
          17.verticalSpaceFromWidth,
          ImageView(
            src: AppImagePath.mine_vip_gold_tip_bg,
            width: double.infinity,
            height: 78.w,
            borderRadius: BorderRadius.circular(8.w),
          ).marginHorizontal(20.w),
        ],
      ),
    );
  }

  Widget _buildGoldItemView(GoldModel item) {
    var free = "";
    if ((item.freeGoldNum ?? 0) > 0) {
      free = '送${item.freeGoldNum}金币';
    }
    if ((item.freeDiamond ?? 0) > 0) {
      free = '$free${free.isNotEmpty ? "+" : ""}${item.freeDiamond}钻石';
    }
    bool isChecked = item.goldId == _selectedModel.goldId;
    return AppBgView(
      width: 108.w,
      // height: 90.w,
      backgroundColor:
          isChecked ? AppColor.color_EEFCFC : AppColor.color_F7F7F7,
      radius: 8.w,
      border: Border.all(
          color: isChecked ? AppColor.color_24d4d0 : AppColor.transparent,
          width: 1.w),
      onTap: () {
        setState(() {
          _selectedModel = item;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              free.isNotEmpty
                  ? Container(
                      decoration: BoxDecoration(
                        borderRadius: Styles.borderRadius.all(4.w),
                        image: const DecorationImage(
                          image: AssetImage(
                            AppImagePath.mine_vip_gold_give_badge_bg,
                          ),
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      height: 17.w,
                      // backgroundColor: AppColor.color_FF4240,
                      padding: EdgeInsets.symmetric(horizontal: 7.w),
                      child: Text(
                        free,
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 10.w,
                        ),
                      ),
                    )
                  : SizedBox(height: 17.w),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextView(
                text: "${item.goldNum ?? .0}",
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
            text: "¥${(item.price ?? .0).toStringAsShort()}",
            fontSize: 15.w,
            color: AppColor.color_858585,
          ),
          16.verticalSpace,
        ],
      ),
    );
  }

  Widget _buildCards() => Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.all(16.w),
        ),
        child: Column(
          children: [
            Text(
              '充值数量',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 14.w,
                fontWeight: FontWeight.w600,
              ),
            ).centerLeft.marginOnly(top: 23.w, bottom: 18.w, left: 12.w),
            DefaultDivider(color: COLOR.color_F0F0F0, marginBottom: 14.w),
            Column(
              spacing: 14.w,
              children: widget.goldList
                  .slices(3)
                  .map(
                    (s) => Row(
                      spacing: 6.w,
                      children: s.map((e) => _buildGoldItemView(e)).toList(),
                    ),
                  )
                  .toList(),
            ).marginHorizontal(12.w)
          ],
        ),
      );

  Widget _buildBuyButton() => Container(
        color: COLOR.white,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: AppBgView(
          height: 70.w,
          imagePath: AppImagePath.mine_vip_buy_vip_bg,
          fit: BoxFit.fill,
          margin: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Image.asset(
                  AppImagePath.mine_vip_customer_service,
                  width: 50.w,
                  height: 50.w,
                ).onTap(kOnLineService),
              ).marginLeft(18.w),
              30.horizontalSpace,
              Expanded(
                child: Center(
                  child: Text(
                    '立即充值',
                    style: TextStyle(
                      color: AppColor.color_40132D,
                      fontSize: 22.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ).marginTop(8.w),
              )
            ],
          ),
          onTap: () => _showPayDialog(),
        ),
      );

  void _showPayDialog() {
    if (_selectedModel.isEmpty) return;
    Get.bottomSheet(
      isScrollControlled: true,
      PayView(
        amount: (_selectedModel.price ?? 0).toDouble(),
        payId: _selectedModel.goldId ?? 0,
        purType: PurTypeEnum.gold,
        payType: _selectedModel.types ?? [],
        isShowBalance: true,
        onPaySuccess: () {
          Get.back();
        },
      ),
    );
  }

  Widget _buildBody() => Container(
        padding: EdgeInsets.only(top: widget.topHeight),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    18.verticalSpaceFromWidth,
                    _buildGoldView(),
                    15.verticalSpaceFromWidth,
                    _buildCards(),
                    Container(
                      color: COLOR.white,
                      height: 150.w,
                    )
                  ],
                ),
              ),
            ),
            _buildBuyButton(),
          ],
        ),
      );

  Widget _buildBodyBg() => Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.mine_vip_gold_bg),
            fit: BoxFit.cover,
          ),
        ),
        height: 0.3.sh,
        width: double.infinity,
      );

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          _buildBodyBg(),
          _buildBody(),
        ],
      );
}
