import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

class GroupMemberInfoResp {
  final String expiredTime;
  final String logo;
  final String nickName;
  final FansTicketType ticketType;
  final int userId;
  final int vipType;

  GroupMemberInfoResp.fromJson(Map<String, dynamic> json)
      : expiredTime = json.asString('expiredTime'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        ticketType = json.asInt('ticketType'),
        userId = json.asInt('userId'),
        vipType = json.asInt('vipType');

  static dynamic toBean(dynamic json) => GroupMemberInfoResp.fromJson(json);
}
