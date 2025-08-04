import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/widget_utils.dart';
import 'package:avatar_glow/avatar_glow.dart';

import '../../../routes/routes.dart';
import 'pairing_logic.dart';
import 'pairing_state.dart';

class PairingPage extends StatefulWidget {
  const PairingPage({Key? key}) : super(key: key);

  @override
  State<PairingPage> createState() => _PairingPageState();
}

class _PairingPageState extends State<PairingPage> {
  final PairingLogic logic = Get.put(PairingLogic());
  final PairingState state = Get.find<PairingLogic>().state;

  @override
  void dispose() {
    Get.delete<PairingLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildAppBar("匹配中",
          backgroundColor: Colors.transparent, white: false),
      backgroundColor: AppColor.black,
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.color_22046a,
              AppColor.color_31046a,
              AppColor.color_3b1616
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 130.h,
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                ImageView(
                  src: AppImagePath.planet_ic_pairing_light,
                  width: 1.sw,
                  height: 313.h,
                ),
                Positioned(
                  width: 180.w,
                  height: 180.w,
                  // top: 85.h,
                  // left: 85.w,
                  child: const ImageView(
                    src: AppImagePath.planet_ic_pairing_circle,
                    fit: BoxFit.fill,
                  ),
                ),
                Positioned(
                  child: Obx(() {
                    if (isEmpty(state.blogger.value.userId)) {
                      return AvatarGlow(
                        // startDelay: const Duration(milliseconds: 100),
                        glowCount: 3,
                        child: Material(
                          // Replace this child with your own
                          elevation: 8.0,
                          color: Colors.transparent,
                          shape: const CircleBorder(),
                          child: ImageView(
                            src: AppImagePath.planet_ic_pairing_planet,
                            fit: BoxFit.contain,
                            width: 150.w,
                            height: 150.w,
                          ),
                        ),
                      );
                    } else {
                      return ImageView(
                        src: state.blogger.value.logo ?? '',
                        width: 150.w,
                        height: 150.w,
                        borderRadius: BorderRadius.circular(70.r),
                      );
                    }
                  }),
                ),
                Positioned(
                  top: 250.h,
                  width: 200.w,
                  child: Obx(() {
                    var blogger = state.blogger.value;
                    return Visibility(
                      visible: notEmpty(blogger.userId),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                blogger.nickName ?? '',
                                style: TextStyle(
                                    fontSize: 14.w, color: AppColor.white),
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              Image.asset(
                                AppImagePath.planet_ic_authed,
                                width: 16.w,
                              ),
                              Text(
                                "已认证",
                                style: TextStyle(
                                    fontSize: 11.w, color: AppColor.white),
                              ),
                            ],
                          ),
                          Text(
                            blogger.info(),

                            ///昆明
                            style: TextStyle(
                                fontSize: 11.w, color: AppColor.white),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
            Obx(() {
              if (isEmpty(state.blogger.value.userId)) {
                return buildPairing();
              } else {
                return buildPairSuccess();
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget buildPairing() {
    return Column(
      children: [
        SizedBox(
          height: 30.h,
        ),
        Center(
          child: Text(
            "匹配中...",
            style: TextStyle(color: AppColor.white, fontSize: 14.w),
          ),
        ),
        SizedBox(
          height: 30.h,
        ),
        Center(
          child: WidgetUtils.buildButton("取消匹配",
              width: 282.w,
              height: 38.h,
              fontSize: 14.w,
              textColor: AppColor.white,
              decoration: BoxDecoration(
                color: AppColor.color_27d4d0,
                borderRadius: BorderRadius.circular(20.r),
              ),
              onTap: () => Get.back()),
        ),
      ],
    );
  }

  Widget buildPairSuccess() {
    return Column(
      children: [
        SizedBox(
          height: 60.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            WidgetUtils.buildButton(
              "",
              width: 104.w,
              height: 32.h,
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(18.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImagePath.planet_ic_pair_home,
                    width: 18.w,
                  ),
                  Text(
                    "Ta的主页",
                    style:
                        TextStyle(fontSize: 14.w, color: AppColor.color_27d4d0),
                  ),
                ],
              ),
              onTap: () => Get.toUserMainHome(state.blogger.value.userId ?? 0),
            ),
            SizedBox(
              width: 45.w,
            ),
            WidgetUtils.buildButton(
              "",
              width: 104.w,
              height: 32.h,
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(18.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImagePath.planet_ic_pair_chat,
                    width: 18.w,
                  ),
                  Text(
                    "马上撩Ta",
                    style:
                        TextStyle(fontSize: 14.w, color: AppColor.color_F75159),
                  ),
                ],
              ),
              onTap: () =>
                  Get.toChatPrivateMessage(state.blogger.value.userId ?? 0),
            ),
          ],
        ),
      ],
    );
  }
}
