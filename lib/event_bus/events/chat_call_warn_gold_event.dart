import 'chat_call_base_event.dart';

final class ChatCallWarnGoldEvent extends ChatCallBaseEvent {}

// 在收到warnGold 之后，延迟挂断任务
final class ChatCallWarnGoldDelayedHangUpEvent extends ChatCallBaseEvent {
  ChatCallWarnGoldDelayedHangUpEvent();
}
