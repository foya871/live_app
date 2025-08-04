import 'package:json2dart_safe/json2dart.dart';

import '../../utils/vip_utils.dart';

class QueryFansGroupMemberResp {
  final String expiredTime;
  final String logo;
  final String nickName;
  final int ticketType;
  final int userId;
  final int vipType;

  bool get isExpired => VipUtils.isExpiredTry(expiredTime) ?? true;

  QueryFansGroupMemberResp.fromJson(Map<String, dynamic> json)
      : expiredTime = json.asString('expiredTime'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        ticketType = json.asInt('ticketType'),
        userId = json.asInt('userId'),
        vipType = json.asInt('vipType');

  static dynamic toBean(dynamic json) =>
      QueryFansGroupMemberResp.fromJson(json);
}
