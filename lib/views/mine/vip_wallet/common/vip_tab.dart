import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/app_bg_view.dart';

import '../../../../assets/app_color.dart';
import '../../../../assets/styles.dart';
import '../../../../components/circle_image.dart';
import '../../../../components/divider/default_divider.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/easy_toast.dart';
import '../../../../components/pay/model/vip_model.dart';
import '../../../../components/pay/pay_view.dart';
import '../../../../components/safe_state.dart';
import '../../../../components/text_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../model/mine/user_daily_vip_welfare_status.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/ad_jump.dart';
import '../../../../utils/color.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../../../../utils/utils.dart';
import '../../../../utils/vip_utils.dart';

const _dailyWelfareTypeDiamond = 1;
const _dailyWelfareTypeVideoCallCoupon = 2;

class _DailyWelfare {
  final int type;

  String get desc => switch (type) {
        _dailyWelfareTypeDiamond => '每日可领取 钻石*3',
        _dailyWelfareTypeVideoCallCoupon => '每日可领取免费视频券*1',
        _ => '',
      };

  String get icon => switch (type) {
        _dailyWelfareTypeDiamond => AppImagePath.mine_vip_daily_welfare_diamond,
        _dailyWelfareTypeVideoCallCoupon =>
          AppImagePath.mine_vip_daily_welfare_video_call_coupon,
        _ => '',
      };

  bool? received(UserDailyVipWelfareStatus? status) {
    if (status == null) return null;
    return switch (type) {
      _dailyWelfareTypeDiamond => status.diamond,
      _dailyWelfareTypeVideoCallCoupon => status.videoCallCoupon,
      _ => null,
    };
  }

  _DailyWelfare.diamond() : type = _dailyWelfareTypeDiamond;

  _DailyWelfare.videoCallCoupon() : type = _dailyWelfareTypeVideoCallCoupon;
}

class VipTab extends StatefulWidget {
  final List<VipModel> vipList;
  final double topHeight;

  const VipTab(this.vipList, {super.key, required this.topHeight});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<VipTab> {
  final _userService = Get.find<UserService>();

  bool get _isVip => _userService.isVip;
  UserDailyVipWelfareStatus? status;

  late VipModel _selectedModel;

  @override
  void initState() {
    super.initState();
    _selectedModel = widget.vipList.firstOrNull ?? VipModel.empty();
    Api.getUserDailyVipWelfareStatus().then((v) {
      if (v != null) {
        setState(() {
          status = v;
        });
      }
    });
  }

  Widget _buildVipStatus() {
    var vipDesc = '';
    if (_isVip) {
      final expiredAt = Utils.dateFmt(
        _userService.user.expiredVip ?? '',
        ['yyyy', '/', 'mm', '/', 'dd'],
      );
      vipDesc = '到期时间:$expiredAt';
    } else {
      vipDesc = '尚未开通VIP';
    }
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.mine_vip_status_bg),
          fit: BoxFit.fitWidth,
        ),
      ),
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      height: 70.w,
      alignment: Alignment.center,
      child: Row(
        spacing: 10.w,
        children: [
          CircleImage.network(_userService.user.logo, size: 50.w),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 3.w,
            children: [
              Text(
                _userService.user.nickName ?? '',
                style: TextStyle(
                  color: COLOR.color_272727,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                vipDesc,
                style: TextStyle(
                  color: COLOR.color_914800,
                  fontSize: 12.w,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildOneVipCard(VipModel model) {
    // final dispriceStrokeColor =
    //     VipUtils.getVipCardDispriceStrokeColor(model.cardType) ?? COLOR.white;
    final priceTextColor =
        VipUtils.getVipCardPriceColor(model.cardType) ?? COLOR.color_432D7A;
    final bg = VipUtils.getVipCardBgAsset(
        model.cardType, _selectedModel.cardId == model.cardId);
    return Container(
      decoration: BoxDecoration(
        image: bg != null
            ? DecorationImage(image: AssetImage(bg), fit: BoxFit.fill)
            : null,
      ),
      width: 133.w,
      height: double.infinity,
      padding: EdgeInsets.only(bottom: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              AppBgView(
                height: 23.w,
                imagePath: (model.giveDiamond ?? 0) > 0
                    ? VipUtils.getVipCardFreeBg(model.cardType)
                    : null,
                fit: BoxFit.fill,
                text: (model.giveDiamond ?? 0) > 0
                    ? '送${model.giveDiamond?.toStringAsShort()}钻石'
                    : "",
                textSize: 10.w,
                textColor: COLOR.white,
                fontWeight: FontWeight.w600,
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                margin: EdgeInsets.only(top: 15.w, left: 15.w),
              ),
              const Spacer(),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                VipUtils.getVipTypeName(model.cardType ?? 0),
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 22.w,
                  fontWeight: FontWeight.w600,
                  height: 0.8,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    Consts.cny,
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 24.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    model.disPrice?.toStringAsShort() ?? '',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 34.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '元',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 16.w,
                    ),
                  ),
                  // StrokeText(
                  //   text: Consts.cny,
                  //   strokeColor: dispriceStrokeColor,
                  //   textStyle: TextStyle(
                  //     color: COLOR.white,
                  //     fontSize: 24.w,
                  //     fontWeight: FontWeight.w600,
                  //   ),
                  // ),
                  // StrokeText(
                  //   text: model.disPrice?.toStringAsShort() ?? '',
                  //   strokeColor: dispriceStrokeColor,
                  //   textStyle: TextStyle(
                  //     color: COLOR.white,
                  //     fontSize: 34.w,
                  //     fontWeight: FontWeight.w600,
                  //   ),
                  // ),
                  // StrokeText(
                  //   text: '元',
                  //   strokeColor: dispriceStrokeColor,
                  //   textStyle: TextStyle(
                  //     color: COLOR.white,
                  //     fontSize: 16.w,
                  //   ),
                  // ),
                ],
              ),
              Text(
                '原价${model.price?.toStringAsShort() ?? ''}',
                style: TextStyle(
                  color: priceTextColor,
                  fontSize: 16.w,
                  height: 1,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: priceTextColor,
                  decorationStyle: TextDecorationStyle.solid,
                ),
              )
            ],
          ),
          Text(
            '立省${((model.price ?? .0) - (model.disPrice ?? .0)).toStringAsShort()}元',
            style: TextStyle(
              color: COLOR.color_380000,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
          ).center
        ],
      ),
    ).onTap(() {
      if (model.cardId == _selectedModel.cardId) return;
      setState(() {
        _selectedModel = model;
      });
    });
  }

  Widget _buildVipCards() => SizedBox(
        height: 184.w,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: widget.vipList.length,
          itemBuilder: (context, index) {
            return _buildOneVipCard(widget.vipList[index]);
          },
          separatorBuilder: (context, index) => 0.horizontalSpace,
        ),
      );

  Future<void> _onTapReceive(_DailyWelfare welfare) async {
    switch (welfare.type) {
      case _dailyWelfareTypeDiamond:
        if (status?.diamond == true) return;
        break;
      case _dailyWelfareTypeVideoCallCoupon:
        if (status?.videoCallCoupon == true) return;
        break;
      default:
        break;
    }
    final ok = await Api.receiveUserDailyVipWelfare(welfare.type);
    if (ok != true) return;
    EasyToast.show('领取成功');
    setState(() {
      switch (welfare.type) {
        case _dailyWelfareTypeDiamond:
          status?.diamond = true;
          break;
        case _dailyWelfareTypeVideoCallCoupon:
          status?.videoCallCoupon = true;
          break;
        default:
          break;
      }
    });
  }

  Widget _buildOneDailyWelfares(_DailyWelfare welfare) {
    final received = welfare.received(status);
    final showBtn = received != null && _userService.isVip;
    return Row(
      mainAxisAlignment:
          showBtn ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(welfare.icon, width: 21.w, height: 21.w),
            10.horizontalSpace,
            Text(
              '开通会员后',
              style: TextStyle(color: COLOR.black, fontSize: 14.w),
            ),
            2.horizontalSpace,
            Text(
              welfare.desc,
              style: TextStyle(color: COLOR.color_f75159, fontSize: 14.w),
            ),
          ],
        ),
        if (showBtn)
          EasyButton(
            received ? '已领取' : '领取',
            width: 56.w,
            height: 24.w,
            borderRadius: Styles.borderRadius.all(16.w),
            backgroundColor: received ? COLOR.color_D4D4D4 : null,
            backgroundGradient: const LinearGradient(
              colors: [
                COLOR.color_FF8005,
                COLOR.color_FF3C35,
              ],
            ),
            textStyle: TextStyle(
              color: received ? COLOR.color_474747 : COLOR.white,
              fontSize: 12.w,
            ),
            onTap: () => _onTapReceive(welfare),
          )
      ],
    );
  }

  Widget _buildDailyWelfares() => Column(
        spacing: 14.w,
        children: [
          _buildOneDailyWelfares(_DailyWelfare.diamond()),
          _buildOneDailyWelfares(_DailyWelfare.videoCallCoupon()),
        ],
      ).marginHorizontal(20.w);

  Widget _buildPrivileges() => Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.top(16.w),
        ),
        child: Column(
          children: [
            Text(
              '—— 彰显尊贵身份 享受专属特权 ——',
              style: TextStyle(
                color: COLOR.color_57301D,
                fontSize: 14.w,
                fontWeight: FontWeight.w600,
              ),
            ).marginOnly(top: 23.w, bottom: 18.w),
            DefaultDivider(color: COLOR.color_F0F0F0, marginBottom: 14.w),
            Image.asset(
              AppImagePath.mine_vip_privileges,
              height: 186.w,
              width: double.infinity,
            ).marginHorizontal(10.w),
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
              50.horizontalSpace,
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '¥',
                          style: TextStyle(
                            color: AppColor.color_40132D,
                            fontSize: 15.w,
                          ),
                        ),
                        Text(
                          (_selectedModel.disPrice ?? .0).toStringAsShort(),
                          style: TextStyle(
                            color: AppColor.color_40132D,
                            fontSize: 26.w,
                          ),
                        ),
                        7.horizontalSpace,
                        Text(
                          '原价${_selectedModel.price?.toStringAsShort()}',
                          style: TextStyle(
                            color: AppColor.color_40132D,
                            fontSize: 15.w,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: AppColor.color_40132D,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextView(
                          text: "立即开通",
                          fontSize: 15.w,
                          color: AppColor.color_40132D,
                          fontWeight: FontWeight.w600,
                        ),
                        TextView(
                          text:
                              "${VipUtils.getVipPricePerDay(_selectedModel.cardType, _selectedModel.disPrice).toStringAsFixed(2)}/天",
                          fontSize: 12.w,
                          color: AppColor.color_40132D,
                        ),
                      ],
                    )
                  ],
                ).marginTop(10.w),
              ),
              36.horizontalSpace,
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
        amount: (_selectedModel.disPrice ?? 0).toDouble(),
        payId: _selectedModel.cardId ?? 0,
        purType: PurTypeEnum.vip,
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
                  children: [
                    18.verticalSpaceFromWidth,
                    _buildVipStatus(),
                    27.verticalSpaceFromWidth,
                    _buildVipCards(),
                    20.verticalSpaceFromWidth,
                    _buildDailyWelfares(),
                    14.verticalSpaceFromWidth,
                    _buildPrivileges(),
                    Container(
                      color: COLOR.white,
                      height: 120.w,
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
            image: AssetImage(AppImagePath.mine_vip_vip_bg),
            fit: BoxFit.cover,
          ),
        ),
        height: 0.4.sh,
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
