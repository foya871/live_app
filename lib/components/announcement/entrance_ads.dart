/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 11:47:44
 * @FilePath: /live_app/lib/components/announcement/entrance_ads.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/initAdvertisementInfo.dart';
import 'package:live_app/utils/logger.dart';

import '../../../../assets/styles.dart';
import '../../../../model/advertisements/ad_resp_model.dart';
import '../image_view.dart';
import '../../generate/app_image_path.dart';
import '../../http/http_service.dart';
import '../../model/advertisements/app_update.dart';
import '../../model/announcement/announcement.dart';
import '../../utils/ad_jump.dart';
import '../../utils/context_link.dart';
import '../../utils/enum.dart';
import 'open_screen_ads.dart';

Future<AppUpdateModel?> checkVersion() async {
  try {
    final versionModel = await httpInstance.get<AppUpdateModel>(
        url: 'sys/version/update', complete: AppUpdateModel.fromJson);
    if (versionModel is AppUpdateModel && versionModel.hasNewVersion == true) {
      return versionModel;
    }
    return null;
  } catch (e) {
    return null;
  }
}

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> toastList = [];

  void cancelOrDimiss() {
    if (acitveIdx.value == toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  /// 弹窗公告
  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildNoticeUI(AnnouncementModel model) {
    return Container(
      width: 280.w,
      height: 324.w,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12.w)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          10.verticalSpaceFromWidth,
          Text('官方公告', style: kTextStyle(COLOR.color_333333, fontsize: 18.w)),
          10.verticalSpaceFromWidth,
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: SingleChildScrollView(
                child: Text.rich(
                    TextSpan(
                      children: contextLink(
                        model.content ?? '',
                        TextStyle(color: COLOR.chatPrimary, fontSize: 14.w),
                      ),
                    ),
                    style: TextStyle(color: Colors.black, fontSize: 12.w)),
              ),
            ),
          ),
          SizedBox(
            width: 252.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 120.w,
                  height: 34.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: COLOR.chatPrimary,
                      borderRadius: BorderRadius.circular(17.w)),
                  child: Text("知道了",
                      style: kTextStyle(COLOR.white,
                          fontsize: 14.w, weight: FontWeight.bold)),
                ).onTap(cancelOrDimiss),
                Container(
                  width: 120.w,
                  height: 34.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: COLOR.chatPrimary,
                      borderRadius: BorderRadius.circular(17.w)),
                  child: Text("立即体验",
                      style: kTextStyle(COLOR.white,
                          fontsize: 14.w, weight: FontWeight.bold)),
                ).onTap(cancelOrDimiss),
              ],
            ),
          ),
          15.verticalSpace,
        ],
      ),
    );
  }

// ignore: no_leading_underscores_for_local_identifiers
  Widget _buildVerticalAds(List<AdvertisementInfos> models) {
    return Container(
      width: 330.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: BoxConstraints(
                maxHeight: 460.w, minWidth: 330.w, maxWidth: 330.w),
            child: SingleChildScrollView(
              child: Wrap(
                runSpacing: 5.w,
                children: models
                    .map((e) => ImageView(
                          src: e.adImage ?? '',
                          width: 330.w,
                          height: 150.w,
                          borderRadius: BorderRadius.circular(5.w),
                        ).onTap(() => kAdjump(e.adJump ?? '', e.adId ?? 0)))
                    .toList(),
              ),
            ),
          ),
          10.verticalSpaceFromWidth,
          Icon(
            size: 40.w,
            Icons.cancel,
            color: Colors.white,
          ).onTap(cancelOrDimiss)
        ],
      ),
    );
  }

  ///android的版本更新
  // ignore: no_leading_underscores_for_local_identifiers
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
                  ).marginLeft(5.w),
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
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: SingleChildScrollView(
                      child: Text.rich(
                        TextSpan(
                          children: contextLink(
                            model.info ?? '',
                            TextStyle(color: COLOR.chatPrimary, fontSize: 14.w),
                          ),
                          style: kTextStyle(COLOR.color_666666, fontsize: 14.w),
                        ),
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
                      ).onTap(cancelOrDimiss),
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

  AppUpdateModel? versionModel;
  //系统更新
  if (!kIsWeb && justBullet == false) {
    versionModel = await checkVersion();
    logger.d('update:${versionModel != null}');
    if (versionModel != null) {
      toastList.add(_buildVersionUpdateUI(versionModel));
    }
  }
  //公告
  if (justBullet == false) {
    try {
      final ann = await httpInstance.get<AnnouncementModel>(
          url: 'sys/ann', complete: AnnouncementModel.fromJson);
      if (ann != null) {
        toastList.add(_buildNoticeUI(ann));
      }
    } catch (e) {
      //ignore
    }
  }

  ///开屏广告
  if (justBullet == false) {
    final models =
        initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEX_POP_ICON);
    if (models.isNotEmpty) {
      toastList.add(OpenScreenAds(
        models: models,
        dismiss: cancelOrDimiss,
      ));
    }
  }

  //活动
  //活动 +弹窗广告
  final bulletItems =
      initSequenceAdvertisementInfo(AdPlaceNameEnum.BULLET_WIDGET);

  if (bulletItems.isNotEmpty) {
    final items = bulletItems.slices(3);
    if (items.isNotEmpty) {
      for (List<AdvertisementInfos> arr in items) {
        toastList.add(_buildVerticalAds(arr));
      }
    }
  } else {
    dismissAction?.call();
  }

  // ignore: no_leading_underscores_for_local_identifiers
  void _maskTapAction() {
    final isAndroidForceUpdate = !kIsWeb &&
        versionModel != null &&
        versionModel.hasNewVersion == true &&
        versionModel.isForceUpdate == true;
    if (isAndroidForceUpdate) {
      ///强制更新点击直接去落地页下载
      jumpExternalAddress(versionModel.link ?? '', null);
      return;
    }
    cancelOrDimiss();
  }

  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: COLOR.black.withValues(alpha: 0.8),
        builder: (_) {
          return BackdropFilter(
            filter: filter,
            child: ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, child) {
                return toastList[value];
              },
            ),
          );
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: _maskTapAction);
  }

  if (toastList.isEmpty) return;
  await showAllAds();
}
