import 'package:json2dart_safe/json2dart.dart';

import '../../event_bus/event_bus.dart';
import '../../event_bus/events/chat_call_no_gold_event.dart';
import '../../event_bus/events/chat_call_warn_gold_event.dart';

const _statusWarnGold = 2;
const _statusNoGold = 3;

class BloggerOnCallReportResp {
  final int status;

  void fireIfNeed() => switch (status) {
        _statusWarnGold => EventBusInst.fire(ChatCallWarnGoldEvent()),
        _statusNoGold => EventBusInst.fire(ChatCallNoGoldEvent()),
        _ => () {},
      };

  bool get isWarnGold => status == _statusWarnGold;

  BloggerOnCallReportResp.fromJson(Map<String, dynamic> json)
      : status = json.asInt('status');
}
