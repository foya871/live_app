import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/components/announcement/entrance_ads.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/advertisements/app_update.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/vip_utils.dart';
import 'package:tuple/tuple.dart';

import '../../utils/dialog_utils.dart';

class MinePageController extends GetxController {
  final userService = Get.find<UserService>();

  RxList<Tuple2<String, String>> list = const [
    Tuple2("我的喜欢", AppImagePath.mine_mine_head_bottom2),
    Tuple2("1v1视讯记录", AppImagePath.mine_mine_head_bottom3),
    Tuple2("查看记录", AppImagePath.mine_mine_head_bottom6),
    Tuple2("兑换码", AppImagePath.mine_mine_head_bottom12),
    Tuple2("官方认证", AppImagePath.mine_mine_head_bottom5),
    Tuple2("官方粉丝群", AppImagePath.mine_mine_head_bottom10),
    Tuple2("商务合作", AppImagePath.mine_mine_head_bottom9),
    if (!kIsWeb) Tuple2("检查更新", AppImagePath.mine_mine_head_bottom13),
  ].obs;

  @override
  void onInit() {
    list.add(Tuple2(
        "免打扰",
        userService.user.disturb == true
            ? AppImagePath.mine_mine_head_bottom14
            : AppImagePath.mine_mine_head_bottom14_colse));
    list.add(const Tuple2("客服热线", AppImagePath.mine_mine_head_bottom11));
    super.onInit();
  }

  onClick(String title) async {
    switch (title) {
      case '通知':
        Get.toNamed(Routes.systemNotification);
        break;
      case '设置': //切换账号
        Get.toNamed(Routes.setting);
        break;
      case '我的主页':
        Get.toMyHome();
        break;
      case '修改资料':
        Get.toNamed(Routes.editUserinfo);
        break;
      case '关注':
        Get.toFans(0);
        break;
      case '好友':
        Get.toFans(1);
        break;
      case '粉丝':
        Get.toFans(2);
        break;
      case '访客':
        Get.toNamed(Routes.visitors);
        break;
      case 'VIP中心':
        Get.toVip();
        break;
      case '我的钱包':
        Get.toWallet();
        break;
      case '推广邀请':
        Get.toShare();
        break;
      case '签到':
        Get.toNamed(Routes.checkIn);
        break;
      case '我的喜欢':
        Get.toNamed(Routes.myLike);
        break;
      case '1v1视讯记录':
        Get.toNamed(Routes.anchorCallHistory);
        break;
      case '官方认证':
        Get.toNamed(Routes.anchorCenter);
        break;
      case '查看记录':
        Get.toNamed(Routes.mineRecord);
        break;
      case '商务合作':
        Get.toNamed(Routes.businessCooperation);
        break;
      case '官方粉丝群':
        Get.toNamed(Routes.officialGroup);
        break;
      case '客服热线':
        kOnLineService();
        break;
      case '兑换码':
        Get.toNamed(Routes.redeemCode);
        break;
      case '检查更新':
        LoadingView.singleton.wrap(
            context: Get.context!,
            asyncFunction: () async {
              final versionModel = await checkVersion();
              if (versionModel != null) {
                SmartDialog.show(builder: (context) {
                  return _buildVersionUpdateUI(versionModel);
                });
              } else {
                ///没有更新版本
                showToast("您目前已是最新版本！");
              }
            });

        break;
      case '免打扰':
        showSetDisturb();
        break;
    }
  }

  setDisturb() {
    final isDisturb = userService.user.disturb ?? false;
    Api.setDisturb(open: !isDisturb).then((response) {
      if (response) {
        userService.user.disturb = !isDisturb;
        userService.updateAPIUserInfo();
        list[8] = Tuple2(
            "免打扰",
            userService.user.disturb == true
                ? AppImagePath.mine_mine_head_bottom14
                : AppImagePath.mine_mine_head_bottom14_colse);
      }
    });
  }

  showSetDisturb() {
    if (!VipUtils.isVip(userService.user.vipType ?? 0,
        expiredVip: userService.user.expiredVip ?? '')) {
      DialogUtils.showOpenVipDialog();
    } else {
      setDisturb();
    }
  }

  Widget _buildVersionUpdateUI(AppUpdateModel model) {
    return SizedBox(
      width: 300.w,
      height: 490.w,
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Container(
            width: 300.w,
            height: 400.w,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(12.w)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                10.verticalSpaceFromWidth,
                Text('版本升级',
                    style: kTextStyle(COLOR.color_333333,
                        fontsize: 22.w, weight: FontWeight.bold)),
                Container(
                  width: 95.w,
                  height: 28.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        AppImagePath.ann_v_bg,
                      ),
                    ),
                  ),
                  child: TextView(
                    text: 'V${model.versionNum}',
                    textAlign: TextAlign.left,
                    fontSize: 14.w,
                    color: const Color(0xff2f6fca),
                  ),
                ).paddingLeft(10.w),
                10.verticalSpaceFromWidth,
                TextView(
                  text: '更新内容',
                  textAlign: TextAlign.left,
                  fontSize: 16.w,
                  color: const Color(0xff666666),
                ),
                10.verticalSpaceFromWidth,
                Expanded(
                  child: Container(
                    width: 272.w,
                    alignment: Alignment.topCenter,
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: SingleChildScrollView(
                      child: Text(
                        model.info ?? '',
                        style: kTextStyle(COLOR.color_666666, fontsize: 14.w),
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (model.isForceUpdate == false)
                      Container(
                        width: 130.w,
                        height: 34.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: COLOR.chatPrimary,
                              width: 1.w,
                            ),
                            borderRadius: BorderRadius.circular(17.w)),
                        child: Text("稍后更新",
                            style:
                                kTextStyle(COLOR.chatPrimary, fontsize: 15.w)),
                      ).onTap(() {
                        SmartDialog.dismiss();
                      }),
                    Container(
                      width: model.isForceUpdate == true ? 272.w : 130.w,
                      height: 34.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17.w),
                        color: COLOR.chatPrimary,
                      ),
                      child: Text("立即升级",
                          style: kTextStyle(COLOR.white,
                              fontsize: 15.w, weight: FontWeight.bold)),
                    ).onTap(() {
                      ///下载落地页apk
                      // final landUrl = Get.find<AppService>().androidLandURL ?? '';
                      // if (landUrl.isNotEmpty) {
                      //   jumpExternalAddress(landUrl, null);
                      //   return;
                      // }

                      ///优先跳转落地页链接没取到才跳转这个link
                      final link = model.link ?? '';
                      if (link.isNotEmpty) {
                        jumpExternalAddress(link, null);
                      }
                    }),
                  ],
                ),
                12.verticalSpaceFromWidth,
              ],
            ).paddingHorizontal(14.w),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset(
              AppImagePath.ann_rocket,
              width: 187.w,
              height: 187.w,
            ),
          )
        ],
      ),
    );
  }
}
