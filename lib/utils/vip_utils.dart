import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';

import '../assets/app_color.dart';

class VipUtils {
  VipUtils._();

  ///判断是否是VIP
  ///这个项目和以往不一样
  ///如果是自己优先以过期时间为准，如果过期时间为空，那就一定不是VIP
  ///如果不是自己，那就只要vipType大于0就是VIP
  static bool isVip(int vipType, {String expiredVip = ""}) {
    if (expiredVip.isEmpty) {
      return false;
    }
    return !isExpired(expiredVip) && vipType > 0;
  }

  static bool isVipMax(int vipType, {String expiredVip = ""}) =>
      vipType == 9 && isVip(vipType, expiredVip: expiredVip);

  /// 获取vip控件
  static getVipView(bool isSelf, int vipType, {String expiredVip = ''}) {
    if (isSelf) {
      if (expiredVip.isEmpty) {
        return const SizedBox.shrink();
      }
      if (vipType <= 0) {
        return const SizedBox.shrink();
      }
      if (VipUtils.isExpired(expiredVip)) {
        return getVipInvalidView(vipType);
      } else {
        return ImageView(
          src: getVipTypeToImagePath(vipType),
          width: 38.w,
          height: 17.w,
        );
      }
    } else {
      return ImageView(
        src: getVipTypeToImagePath(vipType),
        width: 38.w,
        height: 17.w,
      );
    }
  }

  ///用户VIP身份：会员类型 (0-普通用户;  2-周卡; 4-月卡; 6-季卡; 9-年卡)
  ///VIP 未失效图片、失效的使用 getVipInvalidView
  static String getVipTypeToImagePath(int vipType) {
    String imagePath = '';
    switch (vipType) {
      case 2:
        imagePath = AppImagePath.mine_vip_id_week;
        break;
      case 4:
        imagePath = AppImagePath.mine_vip_id_month;
        break;
      case 6:
        imagePath = AppImagePath.mine_vip_id_season;
        break;
      case 9:
        imagePath = AppImagePath.mine_vip_id_year;
        break;
    }
    return imagePath;
  }

  static getVipTypeName(int vipType) {
    String vipName = "未开通";
    switch (vipType) {
      case 2:
        vipName = "周会员";
        break;
      case 4:
        vipName = "月会员";
        break;
      case 6:
        vipName = "季会员";
        break;
      case 9:
        vipName = "年会员";
        break;
    }
    return vipName;
  }

  static double getVipPricePerDay(int? vipType, double? disPrice) {
    disPrice ??= .0;
    return switch (vipType) {
      2 => disPrice / 7,
      4 => disPrice / 30,
      6 => disPrice / 90,
      9 => disPrice / 365,
      _ => double.nan,
    };
  }

  static Color? getVipCardDispriceStrokeColor(int? vipType) =>
      switch (vipType) {
        4 => COLOR.color_758AFF,
        6 => COLOR.color_ff6969,
        9 => COLOR.color_FF8953,
        _ => null,
      };

  static Color? getVipCardPriceColor(int? vipType) => switch (vipType) {
        4 => COLOR.color_48382C,
        6 => COLOR.color_880046,
        9 => COLOR.color_880000,
        _ => null,
      };

  static String? getVipCardBgAsset(int? vipType, bool selected) =>
      switch (vipType) {
        4 => selected
            ? AppImagePath.mine_vip_card_month_bg_y
            : AppImagePath.mine_vip_card_month_bg,
        6 => selected
            ? AppImagePath.mine_vip_card_season_bg_y
            : AppImagePath.mine_vip_card_season_bg,
        9 => selected
            ? AppImagePath.mine_vip_card_year_bg_y
            : AppImagePath.mine_vip_card_year_bg,
        _ => null,
      };

  static String? getVipCardFreeBg(int? vipType) => switch (vipType) {
        4 => AppImagePath.mine_vip_card_month_free_bg,
        6 => AppImagePath.mine_vip_card_season_free_bg,
        9 => AppImagePath.mine_vip_card_year_free_bg,
        _ => null,
      };

  static getVipInvalidView(int vipType) {
    String cardName = getVipTypeName(vipType);
    return AppBgView(
      width: 38.w,
      height: 17.w,
      radius: 4.w,
      backgroundColor: AppColor.color_6A6A6A,
      text: cardName,
      textColor: AppColor.white,
      textSize: 12.w,
    );
  }

  static bool isExpired(String timestamp) {
    DateTime expiryDate = DateTime.parse(timestamp).toUtc(); // 解析并转换为 UTC 时间
    DateTime now = DateTime.now().toUtc(); // 获取当前 UTC 时间
    return now.isAfter(expiryDate); // 过期则返回 true
  }

  static bool? isExpiredTry(String time) {
    try {
      return isExpired(time);
    } catch (e) {
      return null;
    }
  }
}
