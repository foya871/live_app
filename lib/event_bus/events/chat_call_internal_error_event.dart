import 'package:live_app/event_bus/events/chat_call_base_event.dart';

final class ChatCallInternalErrorEvent extends ChatCallBaseEvent {
  final String desc;
  ChatCallInternalErrorEvent(this.desc);
}
