import 'package:live_app/generate/app_image_path.dart';

class VipResource {
  static final Map<int, String> _vipLevel = {
    1: AppImagePath.community_vip_card,
    2: AppImagePath.community_weekly_card,
    4: AppImagePath.community_monthly_card,
    6: AppImagePath.community_year_card,
    9: AppImagePath.community_year_card,
  };

  //用户会员类型 (0-普通用户-0; 1-体验卡; 2-周卡; 4-月卡; 6-季卡; 9-年卡)
  static String getVipRes(int level) {
    return _vipLevel[level] ?? '';
  }
}
