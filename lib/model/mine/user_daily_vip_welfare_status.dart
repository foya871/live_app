import 'package:json2dart_safe/json2dart.dart';

class UserDailyVipWelfareStatus {
  bool diamond;
  bool videoCallCoupon;

  UserDailyVipWelfareStatus.fromJson(Map<String, dynamic> json)
      : diamond = json.asBool('diamond'),
        videoCallCoupon = json.asBool('videoCallCoupon');
}
