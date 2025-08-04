import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../services/user_service.dart';
import '../../utils/extension.dart';

class CallRelationInfoResp {
  final bool canCall;
  final bool fansMember;
  final bool isReporter;
  final int reasonType;
  final int ticketType; //(1-月卡,2-季卡,3-年卡)
  final double unitPrice;

  String get fansMemberName {
    if (!fansMember) return '';
    return switch (ticketType) {
      1 => '月卡粉丝团',
      2 => '季卡粉丝团',
      3 => '年卡粉丝团',
      _ => '粉丝团',
    };
  }

  // 作为拨打者，等待接听时的提示
  String get dialerWaitingTips {
    if (Get.find<UserService>().isBlogger) {
      return fansMemberName;
    }
    return '${unitPrice.toStringAsShort()}金币/1分钟';
  }

  // 作为接听者，等待接听时的提示
  String get receiverWaitingTips => dialerWaitingTips;

  String get reasonTypeDesc => switch (reasonType) {
        1 => '对方不是主播',
        2 => Get.find<UserService>().isBlogger ? '对方账户余额不足' : '账户余额不足',
        _ => '不能通话:$reasonType',
      };

  CallRelationInfoResp.fromJson(Map<String, dynamic> json)
      : canCall = json.asBool('canCall'),
        fansMember = json.asBool('fansMember'),
        isReporter = json.asBool('isReporter'),
        reasonType = json.asInt('reasonType'),
        ticketType = json.asInt('ticketType'),
        unitPrice = json.asDouble('unitPrice');
}
