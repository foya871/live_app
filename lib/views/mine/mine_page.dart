import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/vip_utils.dart';
import 'package:tuple/tuple.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../components/image_view.dart';
import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = controller.userService.user.userId ?? 0;
    return Scaffold(
      backgroundColor: AppColor.color_F7F7F7,
      body: Column(
        children: [
          VisibilityDetector(
            key: Key('$userId'),
            onVisibilityChanged: (info) {
              if (info.visibleFraction == 1.0) {
                controller.userService.updateAPIUserInfo();
              }
            },
            child: Container(height: 1, color: AppColor.transparent),
          ),
          Expanded(child: _bodyView()),
        ],
      ),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          buildHeadView(),
          buildBottom(),
        ],
      ),
    );
  }

  Widget buildHeadView() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColor.transparent,
      shadowColor: AppColor.transparent,
      flexibleSpace: AppBgView(
        imagePath: AppImagePath.mine_head_bg,
        fit: BoxFit.fill,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildMessageSettingView(),
            5.verticalSpace,
            AppBgView(
              width: 95.w,
              height: 28.w,
              backgroundColor: AppColor.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14.w),
                bottomLeft: Radius.circular(14.w),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              onTap: () => controller.onClick("我的主页"),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ImageView(
                    src: AppImagePath.mine_my_home_icon,
                    width: 15.w,
                    height: 12.w,
                  ),
                  3.horizontalSpace,
                  TextView(
                    text: '我的主页',
                    fontSize: 12.w,
                    color: AppColor.playerThemColor,
                  ),
                ],
              ),
            ),
            18.verticalSpace,
            _buildUserInfoView(),
            10.verticalSpace,
            _buildVIPWalletShareView(),
          ],
        ),
      ),
    );
  }

  _buildMessageSettingView() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColor.transparent,
      shadowColor: AppColor.transparent,
      actions: [
        ImageView(
          src: AppImagePath.mine_mine_setting_notice,
          width: 18.w,
        ).onOpaqueTap(() => controller.onClick("通知")),
        20.horizontalSpace,
        ImageView(
          src: AppImagePath.mine_mine_head_setting,
          width: 18.w,
        ).onOpaqueTap(() => controller.onClick("设置")),
        10.horizontalSpace,
      ],
    ).marginRight(12.w);
  }

  _buildUserInfoView() {
    return Container(
      height: 104.w,
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      child: Stack(
        children: [
          ///背景颜色
          Column(
            children: [
              Container(color: AppColor.transparent, height: 10.w),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.w),
                    color: AppColor.white.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ],
          ),

          ///用户信息
          Column(
            children: [
              ///头像、昵称、UID
              SizedBox(
                height: 58.w,
                child: Row(
                  children: [
                    Obx(() => CircleImage.network(
                          controller.userService.user.logo ?? "",
                          size: 58.w,
                          borderColor: Colors.white,
                          borderSize: 2.w,
                        ).onOpaqueTap(() {
                          controller.onClick("修改资料");
                        })),
                    15.horizontalSpace,
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Obx(() => TextView(
                                text:
                                    "${controller.userService.user.nickName ?? 0}",
                                fontSize: 14.w,
                                color: const Color(0xFF272727),
                                fontWeight: FontWeight.w500)),
                            8.horizontalSpace,
                            Image.asset(
                              AppImagePath.mine_ic_nickname_edit,
                              width: 12.w,
                            ).onTap(() => controller.onClick("修改资料")),
                          ],
                        ),
                        5.verticalSpace,
                        Obx(() => TextView(
                              text:
                                  "UID:${controller.userService.user.userId ?? 0}",
                              fontSize: 10.w,
                              color: const Color(0xFF6a7177),
                              fontWeight: FontWeight.w500,
                            )),
                        3.verticalSpace,
                      ],
                    ),
                  ],
                ),
              ),
              10.verticalSpace,

              ///关注、好友、粉丝、访客
              Obx(() {
                final user = controller.userService.user;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildTopItem(user.ua ?? 0, "关注"),
                    buildTopItem(user.friends ?? 0, "好友"),
                    buildTopItem(user.bu ?? 0, "粉丝"),
                    buildTopItem(user.visitor ?? 0, "访客"),
                  ],
                );
              }),
            ],
          ).paddingHorizontal(20.w),
        ],
      ),
    );
  }

  ///关注、好友、粉丝、访客、Item
  Widget buildTopItem(int count, String title) {
    return EasyRichText(
      '${Utils.numFmt(count)} $title',
      defaultStyle: TextStyle(color: const Color(0xFF6a7177), fontSize: 10.w),
      patternList: [
        EasyRichTextPattern(
            targetString: Utils.numFmt(count),
            style: TextStyle(
                color: AppColor.black,
                fontSize: 16.w,
                fontWeight: FontWeight.w600))
      ],
    ).onOpaqueTap(() => controller.onClick(title));
  }

  ///VIP 钱包  分享推广
  Widget _buildVIPWalletShareView() {
    return Obx(() {
      var walletValue = (controller.userService.assets.gold ?? 0.0).obs;
      var diamondValue = (controller.userService.assets.diamond ?? 0.0).obs;
      var showValue = 0.0.obs;
      showValue.value = walletValue.value;
      if (walletValue.value == 0 && diamondValue > 0) {
        showValue.value = diamondValue.value;
      }
      var isVip = VipUtils.isVip(controller.userService.user.vipType ?? 0,
              expiredVip: controller.userService.user.expiredVip ?? '')
          .obs;
      return Column(
        children: [
          _buildVIPWalletShareItemView(
            imagePath: AppImagePath.mine_head_vip_bg_open,
            title: "VIP中心",
            subTitle: isVip.value
                ? "${VipUtils.getVipTypeName(controller.userService.user.vipType ?? 0)}"
                : "您还不是VIP",
            buttonTitle: isVip.value ? "续费" : "去开通",
            buttonTitleColor: const Color(0xFFFF9372),
            isOpenVIP: true,
            margin: EdgeInsets.symmetric(horizontal: 12.w),
            onTap: () => controller.onClick("VIP中心"),
          ),
          6.verticalSpace,
          Row(
            children: [
              Expanded(
                  flex: 1,
                  child: _buildVIPWalletShareItemView(
                    imagePath: AppImagePath.mine_head_wallet_bg,
                    title: "${showValue.value}",
                    subTitle: "我的钱包",
                    buttonTitle: "充值",
                    buttonTitleColor: const Color(0xFFA588EE),
                    isOpenVIP: false,
                    onTap: () => controller.onClick("我的钱包"),
                  )),
              10.horizontalSpace,
              Expanded(
                  flex: 1,
                  child: _buildVIPWalletShareItemView(
                    imagePath: AppImagePath.mine_head_share_bg,
                    title: "${controller.userService.user.inviteUserNum ?? 0}人",
                    subTitle: "推广邀请",
                    buttonTitle: "去邀请",
                    buttonTitleColor: const Color(0xFF7388EF),
                    isOpenVIP: false,
                    onTap: () => controller.onClick("推广邀请"),
                  )),
            ],
          ).marginHorizontal(12.w),
        ],
      );
    });
    // return Obx(
    //   () => VipUtils.isVip(controller.userService.user.vipType ?? 0,
    //           expiredVip: controller.userService.user.expiredVip ?? '')
    //       ? Column(
    //           children: [
    //             _buildVIPWalletShareItemView(
    //               imagePath: AppImagePath.mine_head_vip_bg_open,
    //               title: "VIP中心",
    //               subTitle:
    //                   "${VipUtils.getVipTypeName(controller.userService.user.vipType ?? 0)}",
    //               buttonTitle: "续费",
    //               buttonTitleColor: const Color(0xFFFF9372),
    //               isOpenVIP: true,
    //               margin: EdgeInsets.symmetric(horizontal: 12.w),
    //               onTap: () => controller.onClick("VIP中心"),
    //             ),
    //             6.verticalSpace,
    //             Row(
    //               children: [
    //                 Expanded(
    //                     flex: 1,
    //                     child: _buildVIPWalletShareItemView(
    //                       imagePath: AppImagePath.mine_head_wallet_bg,
    //                       title: "${controller.userService.assets.gold ?? 0.0}",
    //                       subTitle: "我的钱包",
    //                       buttonTitle: "充值",
    //                       buttonTitleColor: const Color(0xFFA588EE),
    //                       isOpenVIP: false,
    //                       onTap: () => controller.onClick("我的钱包"),
    //                     )),
    //                 10.horizontalSpace,
    //                 Expanded(
    //                     flex: 1,
    //                     child: _buildVIPWalletShareItemView(
    //                       imagePath: AppImagePath.mine_head_share_bg,
    //                       title:
    //                           "${controller.userService.user.inviteUserNum ?? 0}人",
    //                       subTitle: "推广邀请",
    //                       buttonTitle: "去邀请",
    //                       buttonTitleColor: const Color(0xFF7388EF),
    //                       isOpenVIP: false,
    //                       onTap: () => controller.onClick("推广邀请"),
    //                     )),
    //               ],
    //             ).marginHorizontal(12.w),
    //           ],
    //         )
    //       : Row(
    //           children: [
    //             Expanded(
    //                 flex: 1,
    //                 child: _buildVIPWalletShareItemView(
    //                   imagePath: AppImagePath.mine_head_vip_bg_no_open,
    //                   title: "VIP中心",
    //                   subTitle: "您还不是VIP",
    //                   buttonTitle: "去开通",
    //                   buttonTitleColor: const Color(0xFFFF9372),
    //                   onTap: () => controller.onClick("VIP中心"),
    //                 )),
    //             10.horizontalSpace,
    //             Expanded(
    //                 flex: 1,
    //                 child: _buildVIPWalletShareItemView(
    //                   imagePath: AppImagePath.mine_head_share_bg,
    //                   title:
    //                       "${controller.userService.user.inviteUserNum ?? 0}人",
    //                   subTitle: "推广邀请",
    //                   buttonTitle: "去邀请",
    //                   buttonTitleColor: const Color(0xFF7388EF),
    //                   onTap: () => controller.onClick("推广邀请"),
    //                 )),
    //           ],
    //         ).marginHorizontal(12.w),
    // );
  }

  _buildVIPWalletShareItemView({
    required String imagePath,
    required String title,
    required String subTitle,
    required String buttonTitle,
    required Color buttonTitleColor,
    bool isOpenVIP = false,
    EdgeInsetsGeometry? margin,
    Function()? onTap,
  }) {
    return AppBgView(
      width: double.infinity,
      height: 73.w,
      radius: 15.w,
      imagePath: imagePath,
      fit: BoxFit.fill,
      margin: margin,
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          if (isOpenVIP)
            ImageView(
              src: AppImagePath.mine_head_vip_bg_open_icon,
              width: 76.w,
              height: 56.w,
            ),
          if (isOpenVIP) 15.horizontalSpace,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: title,
                fontSize: 14.w,
                color: AppColor.white,
                fontWeight: FontWeight.w600,
              ),
              6.verticalSpace,
              TextView(
                text: subTitle,
                fontSize: 12.w,
                color: AppColor.white,
              ),
            ],
          ),
          const Spacer(),
          AppBgView(
            width: 68.w,
            height: 28.w,
            radius: 14.w,
            backgroundColor: AppColor.white.withValues(alpha: 0.7),
            text: buttonTitle,
            textColor: buttonTitleColor,
            textSize: 12.w,
          ),
        ],
      ),
    );
  }

  Widget buildCenterList() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: buildCenterItem(
                      AppImagePath.mine_mine_head_top_img5,
                      "${controller.userService.user.workNum ?? 0}",
                      "作品",
                      "我的发布",
                      "共收获${"${controller.userService.user.workNum ?? 0}"}喜欢",
                      "发布",
                      const Color(0xFF9563ff))),
              8.horizontalSpace,
              Expanded(
                  child: buildCenterItem(
                      AppImagePath.mine_mine_head_top_img6,
                      '${(controller.userService.assets.gold ?? 0.0).toInt()}',
                      "金币",
                      "金币商城",
                      "超值礼品",
                      "逛一逛",
                      const Color(0xFF3d97c8))),
              8.horizontalSpace,
              Expanded(
                  child: buildCenterItem(
                      AppImagePath.mine_mine_head_top_img7,
                      "${controller.userService.user.inviteUserNum ?? 0}",
                      "人",
                      "推广邀请",
                      "上周收益榜单",
                      "去邀请",
                      const Color(0xFF7388ef)))
            ],
          )),
    );
  }

  Widget buildCenterItem(String iconPath, String topTitle, String topTitle1,
      String centerTitle, String buttonTitle, String buttonBtn, Color color) {
    return AspectRatio(
      aspectRatio: 106.w / 126.w,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12.w)),
            image: DecorationImage(image: AssetImage(iconPath))),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            12.verticalSpace,
            EasyRichText(
              '$topTitle $topTitle1',
              defaultStyle: TextStyle(
                color: AppColor.white,
                fontSize: 8.w,
              ),
              patternList: [
                EasyRichTextPattern(
                  targetString: '$topTitle',
                  style: TextStyle(
                    color: AppColor.white,
                    fontSize: 14.w,
                  ),
                )
              ],
            ),
            8.verticalSpace,
            Text(
              centerTitle,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.w,
              ),
            ),
            9.verticalSpace,
            Text(
              buttonTitle,
              style: TextStyle(
                color: Color(0x86FFFFFF),
                fontSize: 10.sp,
              ),
            ),
            6.verticalSpace,
            Center(
              child: Container(
                width: 68.w,
                height: 28.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(28.w)),
                    color: Color(0xB3FFFFFF)),
                alignment: Alignment.center,
                child: Text(
                  buttonBtn,
                  style: TextStyle(
                      color: color,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500),
                ),
              ),
            )
          ],
        ),
      ).onOpaqueTap(() => controller.onClick(centerTitle)),
    );
  }

  buildBottom() {
    return Container(
      margin: EdgeInsets.only(top: 12.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.w), topRight: Radius.circular(12.w)),
          color: Colors.white),
      child: Column(
        children: [
          SizedBox(
            height: 49.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextView(
                  text: "我的服务",
                  fontSize: 14.w,
                  color: AppColor.color_27d4d0,
                  fontWeight: FontWeight.bold,
                ),
                const Spacer(),
                Row(
                  children: [
                    ImageView(
                      src: AppImagePath.mine_head_img_redpacket,
                      width: 12.w,
                      height: 15.w,
                      fit: BoxFit.fill,
                    ),
                    3.horizontalSpace,
                    TextView(
                      text: "签到",
                      fontSize: 14.w,
                      color: AppColor.color_666666,
                    ),
                  ],
                ).onOpaqueTap(() {
                  controller.onClick("签到");
                }),
              ],
            ),
          ),
          const Divider(height: 0.1, color: Colors.black12),
          Obx(() => GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: 18.w, bottom: 80.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisSpacing: 12.w,
                  crossAxisSpacing: 18.w,
                  crossAxisCount: 4,
                  childAspectRatio: 70 / 104),
              itemCount: controller.list.length,
              itemBuilder: (context, index) {
                Tuple2<String, String> item = controller.list[index];
                return ImageView(
                  src: item.item2,
                  width: 70.w,
                  height: 104.w,
                ).onOpaqueTap(() => controller.onClick(item.item1));
              }))
        ],
      ),
    );
  }
}
