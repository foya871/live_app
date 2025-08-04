import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/save_screen/save_screen.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/app_utils.dart';
import 'package:live_app/utils/extension.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../utils/color.dart';
import 'agent_page_controller.dart';

///代理赚钱
class AgentPage extends GetView<AgentPageController> {
  const AgentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyView(),
    );
  }

  _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      title: const Text(
        "分享推广",
        style: TextStyle(color: Colors.white),
      ),
      actions: [
        TextButton(
            onPressed: () => Get.toNamed(Routes.shareRecord),
            child: Text(
              "推广记录",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.w,
              ),
            )),
      ],
    );
    // return AppBar(
    //   backgroundColor: Colors.transparent,
    //   shadowColor: Colors.transparent,
    //   title: TabBar(
    //     tabs: controller.tabs,
    //     controller: controller.tabController,
    //     labelStyle: TextStyle(
    //       color: COLOR.white,
    //       fontSize: 16.w,
    //       fontWeight: FontWeight.bold,
    //     ),
    //     unselectedLabelStyle: TextStyle(
    //       color: COLOR.white,
    //       fontSize: 16.w,
    //     ),
    //     isScrollable: false,
    //     dividerHeight: 0,
    //     indicator: EasyFixedIndicator(
    //       color: COLOR.color_B93FFF,
    //       width: 10.w,
    //       height: 3.w,
    //     ),
    //     indicatorPadding: EdgeInsets.only(bottom: 5.w),
    //     labelPadding: EdgeInsets.only(right: 30.w),
    //   ),
    // );
  }

  _buildBodyView() {
    return Container(
      width: 1.sw,
      height: 1.sh,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              alignment: Alignment.topCenter,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    AppImagePath.mine_mine_share_bg,
                  ),
                ),
              ),
              child:
                  Column(mainAxisAlignment: MainAxisAlignment.start, children: [
                _buildAppBar(),

                10.verticalSpace,
                ImageView(
                  src: AppImagePath.mine_mine_share_text,
                  width: 1.sw * 0.8,
                ),

                ///二维码推广
                10.verticalSpace, _buildAgentShareView(),

                ///保存和分享
                24.verticalSpace, _buildSaveAndShareView(),
                24.verticalSpace, _buildSaveContent(),
                40.verticalSpace,
              ]),
            )
          ],
        ),
      ),
    );
  }

  ///二维码推广
  _buildAgentShareView() {
    return Screenshot(
      controller: controller.screenshotControllers,
      child: Column(
        children: [
          Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: COLOR.hexColor("dedede")),
                  borderRadius: BorderRadius.circular(120.w)),
              width: 130.w,
              height: 130.w,
              child: Center(
                child: Obx(()=>QrImageView(
                  padding: EdgeInsets.all(1.w),
                  data: controller.url.value,
                  size: 91.w,
                  backgroundColor: Colors.white,
                )),
              )),

          SizedBox(
            height: 12.w,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text: "我的推广码：",
                color: COLOR.white,
                fontSize: 18.w,
                fontWeight: FontWeight.w900,
              ),
              3.verticalSpace,
              TextView(
                text: controller.inviteCode.value,
                color: COLOR.white,
                fontSize: 18.w,
                fontWeight: FontWeight.w900,
              ),
            ],
          ),
          // AppBgView(
          //   width: 310.w,
          //   height: 139.w,
          //   padding: EdgeInsets.only(bottom: 8.w, top: 9.w, left: 16.w),
          //   margin: EdgeInsets.symmetric(horizontal: 9.w, vertical: 12.w),
          //   child: Row(
          //     children: [
          //       Expanded(
          //           child: Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           TextView(
          //             text: "我的推广码：",
          //             color: COLOR.color_333333,
          //             fontSize: 15.w,
          //           ),
          //           3.verticalSpace,
          //           TextView(
          //             text: controller.inviteCode.value,
          //             color: COLOR.color_333333,
          //             fontSize: 20.w,
          //           ),
          //           8.verticalSpace,
          //           Obx(() => TextView(
          //                 text: controller.domainFromUrl.value,
          //                 color: COLOR.color_333333,
          //                 fontSize: 16.w,
          //               )),
          //         ],
          //       )),
          //     ],
          //   ),
          // )
        ],
      ),
    );
  }

  ///保存和分享
  _buildSaveAndShareView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          width: 132.w,
          height: 38.w,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(38.w))),
          alignment: Alignment.center,
          child: Text(
            "保存海报分享",
            style: TextStyle(
                color: Color(0xFFf75159),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
        ).onTap(() {
          SaveScreen.onCaptureClick(
              Get.context!, controller.screenshotControllers,
              isBack: false);
        }),
        Container(
          width: 132.w,
          height: 38.w,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(38.w))),
          alignment: Alignment.center,
          child: Text(
            "复制链接分享",
            style: TextStyle(
                color: Color(0xFFf75159),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
        ).onTap(() {
          AppUtils.copyToClipboard(controller.url.value);
        }),
      ],
    );
  }

  _buildSaveContent() {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.symmetric(horizontal: 14.5.w),
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(12.w))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          18.verticalSpace,
          Center(
            child: Text(
              "推广规则",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600),
            ),
          ),
          25.verticalSpace,
          Text(
            "1、推广邀请",
            style: TextStyle(
                color: Color(0xFF565656),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
          10.verticalSpace,
          Text(
            "① 邀请好友并注册，好友充值交易您即可获得50%至70%分成！\n② 邀请用户总交易额每满一千元即可提升10%的分成比例，最高70%",
            style: TextStyle(
                color: Color(0xFF919192),
                fontSize: 14.w,
                fontWeight: FontWeight.w300),
          ),
          25.verticalSpace,
          Text(
            "2、推广邀请攻略",
            style: TextStyle(
                color: Color(0xFF565656),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
          10.verticalSpace,
          Text(
            "① 邀请好友并注册，好友充值交易您即可获得50%至70%分成！\n② 邀请用户总交易额每满一千元即可提升10%的分成比例，最高70%",
            style: TextStyle(
                color: Color(0xFF919192),
                fontSize: 14.w,
                fontWeight: FontWeight.w300),
          ),
          25.verticalSpace,
          Text(
            "2、链接无法打开？",
            style: TextStyle(
                color: Color(0xFF565656),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
          10.verticalSpace,
          Text(
            "因包含成人内容，请勿使用微信、QQ等应用打开，建议使用谷歌、UC、Safari等系统自带浏览器打开",
            style: TextStyle(
                color: Color(0xFF919192),
                fontSize: 14.w,
                fontWeight: FontWeight.w300),
          ),
          40.verticalSpace,
        ],
      ),
    );
  }
}
